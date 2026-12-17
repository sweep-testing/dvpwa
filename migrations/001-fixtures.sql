INSERT INTO users (
  first_name,
  middle_name,
  last_name,
  username,
  pwd_hash,
  is_admin
)
VALUES
  ('Super', NULL, 'Admin', 'superadmin', md5(gen_random_uuid()::text), TRUE),
  ('John', 'William', 'Doe', 'j.doe', md5(gen_random_uuid()::text), FALSE),
  ('Stephen', NULL, 'King', 's.king', md5(gen_random_uuid()::text), FALSE),
  ('Peter', NULL, 'Parker', 'p.parker', md5(gen_random_uuid()::text), FALSE);
-- No well-known passwords are shipped. Every account above gets a random,
-- unguessable hash; the operator must set a real password before use, e.g.:
--   UPDATE users SET pwd_hash = md5('<chosen password>') WHERE username = 'superadmin';

INSERT INTO students (name) VALUES
  ('Chuck'), ('James'), ('Thor'), ('Clint'),
  ('Richie'), ('Bill'), ('Ben'), ('Eddie');

INSERT INTO courses (title, description) VALUES
  ('Math', '2+2 = 5'),
  ('Grammar', 'Wi learn haw tu write korektli'),
  ('Physics', 'E=mc^2');

INSERT INTO marks(student_id, course_id, points) VALUES
  (1, 1, 4), (1, 1, 5), (1, 1, 3), (1, 1, 4),
  (1, 2, 2), (1, 2, 3), (1, 3, 5), (1, 3, 5);
