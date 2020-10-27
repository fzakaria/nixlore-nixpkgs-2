From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.time: init at 0.6.0
Date: Tue, 27 Oct 2020 09:16:17 +0000
Message-ID: <101406.r517487828@nixpkgs.nixlore.dev>
In-Reply-To: <101406@nixpkgs.nixlore.dev>
References: <101406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101406#pullrequestreview-517487828
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excellent :heavy_check_mark: 

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-101406]$ nix-shell -p "terraform_0_13.withPlugins (p: [p.time])"
[nix-shell:~/.cache/nixpkgs-review/pr-101406]$ echo 'provider "time" {}'  > main.tf
[nix-shell:~/.cache/nixpkgs-review/pr-101406]$ terraform init
Initializing the backend...

Initializing provider plugins...
- Finding latest version of hashicorp/time...
- Installing hashicorp/time v0.6.0...
- Installed hashicorp/time v0.6.0 (unauthenticated)

The following providers do not have any version constraints in configuration,
so the latest version was installed.

To prevent automatic upgrades to new major versions that may contain breaking
changes, we recommend adding version constraints in a required_providers block
in your configuration, with the constraint strings suggested below.

* hashicorp/time: version = "~> 0.6.0"

Terraform has been successfully initialized!
```

Reviewed-by: timstott <timstott@users.noreply.github.com>
