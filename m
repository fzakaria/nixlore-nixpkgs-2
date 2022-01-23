From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Sun, 23 Jan 2022 18:41:18 +0000
Message-ID: <155669.rc790314820@nixpkgs.nixlore.dev>
In-Reply-To: <155669.rc790179008@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.rc790179008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r790314820
X-GitHub-Login: schuelermine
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

I re-applied this
