-- Corre esto UNA VEZ en Supabase: SQL Editor > New query > Run
create table if not exists public.stock (
  clave    text primary key,          -- igual que en "ocultos": f.<carpeta>.<número de foto>
  cantidad integer not null check (cantidad >= 0)
);
alter table public.stock enable row level security;
-- todos los visitantes pueden LEER el stock
create policy "stock_leer" on public.stock for select to anon, authenticated using (true);
-- solo usuarios con sesión (tu cuenta administradora) pueden cambiarlo
create policy "stock_insertar" on public.stock for insert to authenticated with check (true);
create policy "stock_editar"   on public.stock for update to authenticated using (true) with check (true);
create policy "stock_borrar"   on public.stock for delete to authenticated using (true);
