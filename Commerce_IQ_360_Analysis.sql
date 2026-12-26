SHOW VARIABLES LIKE 'local_infile';

create database commerce_iq_smalldata;
use commerce_iq_smalldata;

-- shows the count in each table --

show tables;
select 'customers' as table_name , count(*) as total_row from customers
union all
select 'orders' ,count(*) from orders
union all
select 'payments' ,count(*) from payments
union all
select 'order_items' ,count(*) from order_items
union all
select 'products' ,count(*) from products
union all
select 'sellers' ,count(*) from sellers;


-- show if there is any null in pry id in  custumer table --
select customer_id as cust_id ,count(*) as duplicate_count
from customers
group by customer_id 
having count(*) > 1;

select * from customers where customer_id is null;

SELECT *
FROM  customers
WHERE customer_id IS NULL
   OR customer_name IS NULL
   OR city IS NULL
   OR state IS NULL;
   
   
   -- Check duplicate product IDs 
SELECT
    product_id,
    COUNT(*) AS occurrences
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

-- Check duplicate seller IDs
SELECT
    seller_id,
    COUNT(*) AS occurrences
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;
 
 
 -- Check duplicate order IDs

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- Check duplicate order item IDs
SELECT
    order_item_id,
    COUNT(*) AS occurrences
FROM order_items
GROUP BY order_item_id
HAVING COUNT(*) > 1;


-- Check duplicate payment IDs
SELECT
    payment_id,
    COUNT(*) AS occurrences
FROM payments
GROUP BY payment_id
HAVING COUNT(*) > 1;


-- Check whether orders have valid customer IDs
SELECT
    o.order_id,
    o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- Check invalid product IDs in order_items
SELECT
    oi.order_item_id,
    oi.product_id
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

describe customers;


SELECT
    c.customer_name,
    c.customer_id,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;
    
select count(order_id) from orders;

-- wether order exist in order_item --
select o.order_id ,o.customer_id
from orders o
left join order_items oi
on o.order_id = oi.order_id
where o.order_id is null;


-- whether order_item exist in order --
select oi.order_id,oi.order_item_id
from order_items oi
left join orders o
on oi.order_id = o.order_id;


-- whether payment exist in order --
select p.payment_id,p.order_id
from payments p
left join orders o
on p.order_id = o.order_id
where p.order_id is null;

-- order_item exist in product


-- checking null from individual table --
-- customers table --
select * 
from customers
where customer_id is null
or customer_name is null
or city is null
or state is null;

-- order_ item --
select * 
from order_items 
where order_id is null
or order_item_id is null
or product_id is null
or seller_id is null
or quantity is null
or unit_price is null ;

-- orders --
select *
from orders
where order_id is null
or customer_id is null
or order_date is null
or order_status is null;

-- paymnets --
select * from payments
where payment_id is null
or order_id is null
or payment_method is null
or payment_amount is null;

-- products --
select * from products
where product_id is null
or product_name is null
or category is null
or unit_price is null;

-- seller --
select * from sellers
where seller_id is null 
or seller_name is null
or city is null;


-- BUSSINES VALIDATION QN ---

-- 	Find records where quantity is zero or negative. --
select * from order_items
where quantity <= 0;

-- Find records where unit price is negative.--
select * from order_items
where unit_price<= 0;

-- Find products with zero or negative unit price.--
select * from order_items
where unit_price<= 0;

-- 	Find payments with negative or zero payment amount.--
SELECT *
FROM payments
WHERE payment_amount <= 0;

-- 	Find orders with a future order date. --
SELECT *
FROM orders
WHERE order_date > CURDATE();

--  Check all different order statuses.--
SELECT DISTINCT order_status
FROM orders;

-- 	 Check all different payment methods. --
SELECT DISTINCT payment_method
FROM payments;


-- check data type validation --
describe customers;
describe order_items;
describe orders;
describe payments;
describe products; 
describe sellers;

select customer_id from customers
limit 10;
select * from customers;
select * from  order_items;
select * from orders;
select * from payments;
select * from products;
select * from sellers;

--  order_ date from orders data type mistake --
SELECT order_date
FROM orders
LIMIT 10;

alter table orders
modify column order_date date;

select * from commerce_iq_smalldata;
SELECT count(*) FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM products;
SELECT * FROM sellers;
SELECT * FROM payments;

DESCRIBE customers;
DESCRIBE orders;

DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE payments;

use commerce_iq_smalldata;
-- Bussiness Analysis --
-- total customer --
select count(*) AS customer_name from customers;

-- total order --
select count(*) as customer_id from orders;

-- total product --
select count(*) as product_name from products;

SELECT COUNT(DISTINCT product_id) AS total_products
FROM products;

-- total revenue --
select sum(quantity*unit_price) as total_revenue from order_items;

-- total payments --
select sum(payment_amount) as total_payment from payments;

-- average order value --
select avg (payment_amount) as average_order_value from payments;
-- distinct --
SELECT
    SUM(quantity * unit_price) / COUNT(DISTINCT order_id) AS average_order_value
FROM order_items;

-- total quantity sold--
select sum(quantity) as total_quantity from order_items;

-- how many order each customer placed --
select c.customer_name, c.customer_id,
count(o.order_id) as total_order 
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name;

-- which customer order the higest order --
select c.customer_name, c.customer_id,
count(o.order_id) as total_order 
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
order by total_order DESC;

-- how much each customer paid --
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

-- top 5 highest spending customers --
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
limit 5;

-- never placed an order --
select c.customer_name,c.customer_id
from customers c
left join orders o 
on c.customer_id = o.customer_id
where o.order_id is null;

-- how many unit of each product sold --
select p.product_name,p.product_id,
sum(oi.quantity) as total_unit_sold
from products p 
join order_items oi
on p.product_id = oi.product_id
group by p.product_name ,p.product_id
order by total_unit_sold desc;

-- Which products generate the highest revenue? --
select 
   p.product_name,
   p.product_id,
   sum(oi.quantity*oi.unit_price) as total_revenue
from products p
join order_items oi
on p.product_id = oi.product_id
group by p.product_name , p.product_id
order by total_revenue desc;

-- Which product is the best-selling product by quantity?--
select 
  p.product_id,
  p.product_name,
  sum(oi.quantity) as total_quantity
from products p
join order_items oi 
on p.product_id = oi.product_id
group by p.product_name,p.product_id
order by total_quantity desc 
limit 1;

-- What is the revenue generated by each product category?
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Which products have never been sold? --
SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- How many items has each seller sold?
SELECT
    s.seller_id,
    s.seller_name,
    SUM(oi.quantity) AS total_units_sold
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_name
ORDER BY total_units_sold DESC;


-- How much revenue does each seller generate?
SELECT
    s.seller_id,
    s.seller_name,
    SUM(oi.quantity * oi.unit_price) AS seller_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_name
ORDER BY seller_revenue DESC;


-- Who are the top 3 sellers by revenue?
SELECT
    s.seller_name,
    SUM(oi.quantity * oi.unit_price) AS seller_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_name
ORDER BY seller_revenue DESC
LIMIT 3;


-- Payment Analysis
-- How much money was received through each payment method?
SELECT
    payment_method,
    SUM(payment_amount) AS total_payment
FROM payments
GROUP BY payment_method
ORDER BY total_payment DESC;


-- How many payments were made using each payment method?
SELECT
    payment_method,
    COUNT(payment_id) AS payment_count
FROM payments
GROUP BY payment_method
ORDER BY payment_count DESC;


-- What is the average payment amount for each payment method?
SELECT
    payment_method,
    AVG(payment_amount) AS average_payment
FROM payments
GROUP BY payment_method;


-- Order Analysis
-- How many orders are in each order status?
SELECT
    order_status,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- What is the total revenue generated by each order status?
SELECT
    o.order_status,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_revenue DESC;


-- What is the monthly revenue trend?
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- Which month had the highest revenue?
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY sales_month
ORDER BY monthly_revenue DESC
LIMIT 1;

select avg(customer_spending) as avg_spending
from (
select 
   o.customer_id,
   sum(oi.quantity*oi.unit_price) as customer_spending
   from orders o
   join order_items oi 
   on o.order_id = oi.order_id
   group by o.customer_id
   ) as customers_totals;
   
   select 
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            o.customer_id,
            SUM(oi.quantity * oi.unit_price) AS customer_spending
        FROM orders o
        JOIN order_items oi
            ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) AS customer_totals
)
ORDER BY total_spending DESC;

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            o.customer_id,
            SUM(oi.quantity * oi.unit_price) AS customer_spending
        FROM orders o
        JOIN order_items oi
            ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) AS customer_totals
)
ORDER BY total_spending DESC;

-- advance sql 

-- Q1. Find customers who spend more than the average customer spending.--

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            o.customer_id,
            SUM(oi.quantity * oi.unit_price) AS customer_spending
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) AS customer_totals
)
ORDER BY total_spending DESC;

-- Q2. Find products priced above the average product price.
SELECT
    product_id,
    product_name,
    unit_price
FROM products
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM products
);

-- Q3. Find customers who have placed at least one order.
SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

-- Q4. Find customers who have never placed an order.
SELECT
    customer_id,
    customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);

-- Q5. Find products that have never been sold.
SELECT
    product_id,
    product_name
FROM products
WHERE product_id NOT IN (
    SELECT product_id
    FROM order_items
);

-- Common Table Expressions (CTEs)
-- Q6. Calculate total spending for every customer using a CTE.
WITH customer_sales AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.customer_id
)
SELECT *
FROM customer_sales
ORDER BY total_spending DESC;

-- Q7. Find the top 5 customers by spending.
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_sales
ORDER BY total_spending DESC
LIMIT 5;

-- Q8. Calculate revenue by product category using a CTE.
WITH category_sales AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.category
)
SELECT *
FROM category_sales
ORDER BY revenue DESC;


-- Q9. Find categories generating revenue above average category revenue.

WITH category_sales AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.category
)
SELECT *
FROM category_sales
WHERE revenue > (
    SELECT AVG(revenue)
    FROM category_sales
);


-- Q10. Rank customers according to their total spending.
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_spending,
    RANK() OVER (ORDER BY total_spending DESC) AS customer_rank
FROM customer_sales;

--  Q11. Give each product a row number based on revenue.
WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT
    product_id,
    product_name,
    revenue,
    ROW_NUMBER() OVER (ORDER BY revenue DESC) AS row_num
FROM product_sales;

--  Q12. Find the highest-spending customer in each state.
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.state,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name, c.state
),
ranked_customers AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY state
            ORDER BY total_spending DESC
        ) AS customer_rank
    FROM customer_sales
)
SELECT *
FROM ranked_customers
WHERE customer_rank = 1;

--  Q13. Compare all three ranking functions for customer spending.
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    total_spending,
    ROW_NUMBER() OVER (ORDER BY total_spending DESC) AS row_number_rank,
    RANK() OVER (ORDER BY total_spending DESC) AS rank_value,
    DENSE_RANK() OVER (ORDER BY total_spending DESC) AS dense_rank_value
FROM customer_sales;


--  Q14. Find the second-highest spending customer.
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
),
ranked_customers AS (
    SELECT *,
        DENSE_RANK() OVER (
            ORDER BY total_spending DESC
        ) AS spending_rank
    FROM customer_sales
)
SELECT *
FROM ranked_customers
WHERE spending_rank = 2;


--  Q15. Calculate monthly revenue.
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT *
FROM monthly_sales
ORDER BY sales_month;


-- Q16. Calculate cumulative monthly revenue.
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    sales_month,
    revenue,
    SUM(revenue) OVER (
        ORDER BY sales_month
    ) AS running_total
FROM monthly_sales;


-- Q17. Compare monthly revenue with the previous month.
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    sales_month,
    revenue,
    LAG(revenue) OVER (
        ORDER BY sales_month
    ) AS previous_month_revenue
FROM monthly_sales;


-- Q18. Calculate month-over-month revenue growth.
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
monthly_comparison AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    revenue,
    previous_revenue,
    ROUND(
        (revenue - previous_revenue) / NULLIF(previous_revenue, 0) * 100,
        2
    ) AS growth_percentage
FROM monthly_comparison;

-- Q19. Show the next month's revenue.
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    sales_month,
    revenue,
    LEAD(revenue) OVER (
        ORDER BY sales_month
    ) AS next_month_revenue
FROM monthly_sales;


-- Q20. Find the top 3 products by revenue in each category.
WITH product_sales AS (
    SELECT
        p.category,
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.category, p.product_id, p.product_name
),
ranked_products AS (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS product_rank
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE product_rank <= 3;
use commerce_iq_smalldata;
SHOW VARIABLES LIKE 'bind_address';
SHOW VARIABLES LIKE 'port';


