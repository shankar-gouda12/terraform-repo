
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Connect Terraform to AWS Sydney region
provider "aws" {
  region = "ap-southeast-2"
}

# Create EC2 instance
resource "aws_instance" "my_server" {
  ami           = "ami-07300d93018670078"
  instance_type = "t3.micro"

  # Require IMDSv2
  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name        = "Terraform-EC2"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}

# Display EC2 instance ID
output "instance_id" {
  value = aws_instance.my_server.id
}

# Display public IP
output "instance_public_ip" {
  value = aws_instance.my_server.public_ip
}
