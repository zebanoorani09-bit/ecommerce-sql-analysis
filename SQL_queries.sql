=====================================================
 E-Commerce Sales Analysis Using SQL =====================================================

 Query 1: Preview Dataset
 Purpose: Understand structure and data

SELECT *
FROM ecommerce
LIMIT 10;



 Query 2: Check Missing Values
 Purpose: Identify incomplete records

SELECT *
FROM ecommerce
WHERE customer_id IS NULL
OR price IS NULL
OR total_sales IS NULL;



 Query 3: Check Duplicate Orders
 Purpose: Identify duplicate order IDs

SELECT order_id,
COUNT(*)
FROM ecommerce
GROUP BY order_id
HAVING COUNT(*) > 1;



 Query 4: Category-wise Sales Analysis
 Purpose: Identify highest revenue category

SELECT category,
SUM(total_sales) AS sales
FROM ecommerce
GROUP BY category
ORDER BY sales DESC;



 Query 5: Return Analysis
 Purpose: Identify category-wise returns

SELECT category,
COUNT(*) AS total_returns
FROM ecommerce
WHERE returned='Yes'
GROUP BY category
ORDER BY total_returns DESC;



 Query 6: Customer Age Analysis
 Purpose: Average age by gender

SELECT customer_gender,
AVG(customer_age) 
FROM ecommerce
GROUP BY customer_gender;



 Query 7: Region Analysis
 Purpose: Identify region with most orders

SELECT region,
COUNT(*) 
FROM ecommerce
GROUP BY region
ORDER BY total_orders DESC;



 Query 8: Payment Method Analysis
 Purpose: Find most used payment method

SELECT payment_method,
COUNT(*) 
FROM ecommerce
GROUP BY payment_method
ORDER BY usage_count DESC;







