From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-rancher2: 1.8.3 -> 1.13.0
Date: Thu, 22 Apr 2021 13:29:49 +0000
Message-ID: <120187.r642201848@nixpkgs.nixlore.dev>
In-Reply-To: <120187@nixpkgs.nixlore.dev>
References: <120187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120187#pullrequestreview-642201848
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Beautiful :tada: 
```
nixpkgs-review pr 120187
[nix-shell:~/.cache/nixpkgs-review/pr-120187]$ nix-shell -I nixpkgs=./nixpkgs -p 'terraform.withPlugins (p : with p;[rancher2])'
[nix-shell:~/.cache/nixpkgs-review/pr-120187]$ echo 'provider "rancher2" {}' > providers.tf
[nix-shell:~/.cache/nixpkgs-review/pr-120187]$ terraform init

Initializing the backend...

Initializing provider plugins...

The following providers do not have any version constraints in configuration,
so the latest version was installed.

To prevent automatic upgrades to new major versions that may contain breaking
changes, it is recommended to add version = "..." constraints to the
corresponding provider blocks in configuration, with the constraint strings
suggested below.

* provider.rancher2: version = "~> 1.13"
```

Reviewed-by: timstott <timstott@users.noreply.github.com>
