use olist_store_analysis;

select count(*) from olist_customers_dataset;
select count(*) from olist_order_items_dataset;
select count(*) from olist_order_payments_dataset;
select count(*) from olist_order_reviews_dataset;
select count(*) from olist_orders_dataset;
select count(*) from olist_products_dataset;
select count(*) from olist_sellers_dataset;
select count(*) from product_category_name_translation;


select * from olist_order_items_dataset;
select * from olist_orders_dataset;
select * from olist_order_payments_dataset;
select * from olist_customers_dataset;
select * from olist_order_reviews_dataset;
select * from olist_products_dataset;
select * from olist_sellers_dataset;
select * from product_category_name_translation;


# KPI--1: Weekday Vs Weekend (order_purchase_timestamp) Payment Statistics

select
kpi1.day_end,
concat(round(kpi1.total_payment/(select sum(payment_value) from olist_order_payments_dataset) *100,2)
, '%') as percentage_values

from
( select ord.day_end, sum(pmt.payment_value) as total_payment
from olist_order_payments_dataset as pmt
JOin
( select distinct order_id,
case
when weekday(order_purchase_timestamp) in (5,6) then "weekend"
else "weekday"
end as Day_end
from olist_orders_dataset) as ord
on ord.order_id = pmt.ï»¿order_id
group by ord.day_end) as kpi1;




#2nd -- KPI
#Number of Orders with review score 5 and payment type as credit card.

SELECT
count(distinct P.ï»¿order_id) As NumberofOrders
FROM
olist_order_payments_dataset p
JOIN 
olist_order_reviews_dataset r ON p.ï»¿order_id = r.Order_id
Where
r.Review_score = 5
AND p.Payment_type = 'credit_card';

#3rd -- KPI
#Average number of days taken for order_delivered_customer_date for pet_shop
Select
Product_Category_name,
round(AVG(DATEDIFF(Order_Delivered_Customer_Date, Order_Purchase_Timestamp))) AS avg_delivery_time
FROM
olist_orders_dataset o
JOIN 
olist_order_items_dataset i ON i.order_id = o.order_id
JOIN 
olist_products_dataset p ON p.product_id=i.product_id

WHERE
p.Product_Category_name = 'pet_shop'
AND o.Order_DElivered_customer_Date IS NOT NULL;


#4th -- KPI
#Average price and payment values from customers of sao paulo city

SELECT
round(AVG(i.Price)) AS average_price,
round(AVG(p.Payment_value)) AS average_payment
from
olist_customers_dataset c
JOIN
olist_orders_dataset o ON c.Customer_id = o.Customer_id
JOIN
olist_order_items_dataset i ON o.Order_id = i.Order_id
JOIN
olist_order_payments_dataset p ON o.Order_id = p.ï»¿order_id
WHERE
c.customer_city = 'Sao Paulo';


#5th -- KPI
#Relationship between shipping days (order_delivered_customer_date - order_purchase_timestamp) Vs review scores.


SELECT
round(AVG(DATEDIFF(Order_Delivered_Customer_Date, Order_Purchase_Timestamp)),0) AS AvgShippingDays,
Review_score
FROM
olist_orders_dataset o
JOIN
olist_order_reviews_dataset r ON o.Order_id = r.Order_id
WHERE
Order_Delivered_Customer_Date IS NOT NULL
AND Order_Purchase_Timestamp IS NOT NULL
GROUP BY Review_score
ORDER BY Review_score desc;

