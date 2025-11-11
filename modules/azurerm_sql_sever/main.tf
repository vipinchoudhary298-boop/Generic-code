resource "azurerm_mssql_server" "sql_server" {
  for_each                     = var.servers
  name                         = each.value.server_name
  resource_group_name          = each.value.rg_name
  location                     = each.value.location
  version                      = each.value.version
  administrator_login          = each.value.administrator_login
  administrator_login_password = each.value.administrator_login_password
}

output "sql_server_id" {

  value = azurerm_mssql_server.sql_server.id

}
