-- SQL Practicse Excercise

-- 1. print out everything from albums table

SELECT * 
FROM albums;

--2. print out the titles of the artist whose ArtistId is 50

SELECT Title 
FROM albums
WHERE ArtistId ='50';

-- 3. Provide a query showing a unique list of billing countries from the Invoice table.

SELECT DISTINCT BillingCountry
FROM invoices;


--4. print out the number of distinct artists

SELECT count(DISTINCT ArtistId)
FROM artists;



--5. print out the first three tracks in the tracks table

SELECT * 
FROM tracks 
limit 3;


--6.print out the first 8 invoiced track sales from the invoice_items table

SELECT TrackId, sum(Unitprice * Quantity) as Sales
FROM invoice_items
GROUP by TrackId
ORDER by sales desc
limit 8 ;


--7. Provide a query only showing the Customers from Brazil.


SELECT *
FROM customers
WHERE Country = 'Brazil';



--8. Provide a query showing Customers (just their full names (Last name + First name, customer ID
--and country) who are not in the US.


SELECT 
CustomerId, Country, concat(LastName,' ',FirstName) as Fullname
FROM customers
WHERE Country != 'USA';

--9. Provide a query showing only the Employees who are Sales Agents

SELECT *
FROM employees
WHERE Title like 'Sales %Agent';


--10. Provide a query that shows the # of invoices per country. HINT: GROUP BY

SELECT 
    BillingCountry,
    COUNT(InvoiceId) AS NumberOfInvoices
FROM invoices
GROUP BY BillingCountry;


--11. Summarize the sales (sum of total in invoices) by country
--show them in descending order by the total sales

select sum(Total) as Total_Sales, BillingCountry
FROM invoices
GROUP by BillingCountry
ORDER by Total_Sales desc;


--12. Summarize the sales (sum of total in invoices) by country
--show only countries with more than 50 sales
--them in descending order by the total sales

select sum(Total) as sum_total, BillingCountry
FROM invoices
GROUP by BillingCountry
having  sum_total > 50
ORDER by sum_total desc;


--13. Summarize the sales (sum of total in invoices) by country
--show only countries with more than 50 sales
--them in descending order by the total sales
--Use only the first 99 invoices

select sum(Total) as sum_total, BillingCountry
FROM invoices
WHERE InvoiceId <= 99
GROUP by BillingCountry
having  sum_total > 50
ORDER by sum_total desc;


--14. Summarize the sales (sum of total in invoices) by country
--show only countries with more than 50 sales
--them in ascending order by the total sales
--Use only invoices in 2012 or later


select sum(Total) as sum_total, BillingCountry
FROM invoices
WHERE InvoiceDate >= '2012-01-01'
GROUP by BillingCountry
having  sum_total > 50
ORDER by sum_total desc;




---- Give the total sales for each country, show the highest on the top

select 
COUNT(InvoiceId) AS NumberOfInvoices,
sum(Total) as sum_total, 
BillingCountry
FROM invoices
GROUP by BillingCountry
ORDER by sum_total desc;


-- -- Give the country in which sales are the highest and show the total sales


select 
COUNT(InvoiceId) AS NumberOfInvoices,
sum(Total) as sum_total, 
BillingCountry
FROM invoices
GROUP by BillingCountry
ORDER by sum_total desc
limit 1;

------------------------
select 
COUNT(InvoiceId) AS NumberOfInvoices,
sum(Total) as sum_total, 
BillingCountry, BillingCity
FROM invoices
GROUP by BillingCountry, BillingCity
ORDER by sum_total desc
limit 1;




