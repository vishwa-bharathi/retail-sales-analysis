use sales_analysis;
select * from sales_analysis;
-- 1. What is the total revenue generated during the analysis period? 
select sum(Revenue) total_revenue
from sales_analysis
where InvoiceNo not like  'C%';

-- 2. How many unique orders (invoices) were placed? 
select count(DISTINCT InvoiceNo) total_unique_orders
from sales_analysis
WHERE InvoiceNo NOT LIKE 'C%'
 ORDER BY InvoiceNo ASC
 ;



-- 3. How has revenue trended over time (monthly)? 
select YEAR(Invoice_Date) Year,
MONTH(Invoice_Date) Month,sum(Revenue) total_revenue from sales_analysis
where InvoiceNo not like 'C%'
group by YEAR(Invoice_Date),
MONTH(Invoice_Date)
order by YEAR(Invoice_Date),
MONTH(Invoice_Date) desc;


-- 4. Which products generate the highest revenue? 
select StockCode,sum(Revenue) TOT_REV
FROM sales_analysis
WHERE InvoiceNo NOT LIKE 'C%'
GROUP BY StockCode
ORDER BY TOT_REV DESC
LIMIT 10 ;

-- 5. Which countries contribute the most to total sales? 
select Country,sum(Revenue) total_sales
from sales_analysis
where InvoiceNo not like 'C%'
group by Country
order by total_sales desc;

-- 6. What is the average order value (AOV)? 
select sum(Revenue)/count(DISTINCT InvoiceNo) avg_order_value
from sales_analysis
where InvoiceNo not like 'C%'
;
-- 7. How many repeat customers are there compared to one-time customers? 
SELECT Customer_type,count(*) customer_count
from(
SELECT  CustomerID,count(InvoiceNo) AS ORDER_COUNT,
CASE 
	WHEN count(InvoiceNo)  >1 THEN 'Repeated customers'
    WHEN count(InvoiceNo)  =1 THEN 'one time customers'
END   AS Customer_type 
   from sales_analysis
WHERE InvoiceNo NOT LIKE 'C%'and CustomerID is not null
group by CustomerID) t 
group by Customer_type;








        
        
