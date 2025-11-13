Day 11 (14/11): DISTINCT and Handling Duplicates


### Practice Questions:

1. List all unique services in the patients table.
2. Find all unique staff roles in the hospital.
3. Get distinct months from the services_weekly table.

select distinct(service) from patients;

select distinct(role) from staff;


select distinct(month) from services_weekly;


### Daily Challenge:

--**Question:** Find all unique combinations of service and event type from the services_weekly
--table where events are not null or none, along with the count of occurrences for
--each combination.
--Order by count descending.


select service,event,count(*) as occurences from services_weekly
where event is not null and event != 'none' 
group by service,event
order by occurences desc;




