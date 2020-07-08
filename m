From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exoscale-cli: 1.12.0 -> 1.14.0
Date: Wed, 08 Jul 2020 12:05:27 +0000
Message-ID: <92705.rc451490133@nixpkgs.nixlore.dev>
In-Reply-To: <92705.rc451487795@nixpkgs.nixlore.dev>
References: <92705@nixpkgs.nixlore.dev> <92705.rc451487795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92705#discussion_r451490133
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
> @@ -2,17 +2,17 @@
> [...]
>      repo   = "cli";
>      rev    = "v${version}";
> -    sha256 = "04ym7mfv565icj3lmd2nrvq9asawwmmzg09681pj9py61ws56bxr";
> +    sha256 = "10sx542m6r6yq99nqn69bjfc6rv4nr9swi74rfccxb7dbifdrqpp";
>    };
>  
>    goPackagePath = "github.com/exoscale/cli";
> -  goDeps = ./deps.nix;

If it's a refactoring, you could put these lines in a separate commit such that the first commit only consists of bumping the version and the hash.
