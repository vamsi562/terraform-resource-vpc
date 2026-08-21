module "vpc" {
  # source                = "../modules/vpc"
  source                = "git::https://github.com/vamsi562/terraform-resource-vpc.git"
  cidr_block            = "10.0.0.0/16"
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24"]
  database_subnet_cidrs = ["10.0.21.0/24", "10.0.22.0/24"]
  project_name          = "roboshop"
  environment           = "dev"
}
