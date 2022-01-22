From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Sat, 22 Jan 2022 19:53:33 +0000
Message-ID: <155669.rc790179008@nixpkgs.nixlore.dev>
In-Reply-To: <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r790179008
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -57,6 +57,80 @@ The function `mkOption` accepts the following arguments.
> [...]
> +
> +Usage:
> +
> +```nix
> +mkPackageOption pkgs "name" { default = [ "path" "in" "pkgs" ]; example = "literal example"; }
> +```
> +
> +Creaties an Option attribute set for an option that specifies the package a module should use for some purpose.

```suggestion
Creates an Option attribute set for an option that specifies the package a module should use for some purpose.
```
