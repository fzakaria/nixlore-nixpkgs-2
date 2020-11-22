From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.kubernetes: 1.11.3 -> 1.13.2
Date: Sun, 22 Nov 2020 17:11:44 +0000
Message-ID: <104618.c731778947@nixpkgs.nixlore.dev>
In-Reply-To: <104618@nixpkgs.nixlore.dev>
References: <104618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104618#issuecomment-731778947
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ nix-shell -I nixpkgs=$HOME/Sources/GitHub/nixpkgs -p 'terraform_0_13.withPlugins (p: with p; [kubernetes])' --command "terraform init"
Initializing modules...

Initializing the backend...

Initializing provider plugins...
- terraform.io/builtin/terraform is built in to Terraform
- Using previously-installed hashicorp/kubernetes v1.13.3

The following providers do not have any version constraints in configuration,
so the latest version was installed.

Terraform has been successfully initialized!
```
