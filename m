From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 23 Jun 2021 22:04:41 +0000
Message-ID: <127948.rc657492077@nixpkgs.nixlore.dev>
In-Reply-To: <127948.rc657487214@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.rc657487214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r657492077
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -1,22 +1,29 @@
> [...]
> +, fetchFromGitHub
> +, makeWrapper
> +, clang
> +, chez
> +, gmp
>  }:
>  
> +# NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs

I am more hopeful that @claymager will upstream at least some of it, haven't checked the license so maybe I could check that and upstream some of the stuff.
