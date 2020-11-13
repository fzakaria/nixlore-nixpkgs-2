From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.gitlab: 2.9.0 -> 3.1.0
Date: Fri, 13 Nov 2020 08:09:39 +0000
Message-ID: <103632.c726592430@nixpkgs.nixlore.dev>
In-Reply-To: <103632@nixpkgs.nixlore.dev>
References: <103632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103632#issuecomment-726592430
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ nixpkgs-review pr 103632

[nix-shell:~/.cache/nixpkgs-review/pr-103632-1]$ cat > versions.tf << EOF
> terraform {
>   required_providers {
>     gitlab = {
>       source  = "gitlabhq/gitlab"
>       version = "3.1.0"
>     }
>   }
> }
> EOF

[nix-shell:~/.cache/nixpkgs-review/pr-103632-1]$ terraform
terraform                         terraform-provider-gitlab_v3.1.0

[nix-shell:~/.cache/nixpkgs-review/pr-103632-1]$ terraform init

Initializing the backend...

Initializing provider plugins...
- Finding gitlabhq/gitlab versions matching "3.1.0"...
- Installing gitlabhq/gitlab v3.1.0...
- Installed gitlabhq/gitlab v3.1.0 (unauthenticated)

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

[nix-shell:~/.cache/nixpkgs-review/pr-103632-1]$
```
