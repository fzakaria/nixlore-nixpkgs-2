From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 19:17:06 +0000
Message-ID: <120534.rc619697974@nixpkgs.nixlore.dev>
In-Reply-To: <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev> <120534.patch.c357fbeb5176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#discussion_r619697974
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -512,3 +512,73 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
> +
> +Here are examples of package tests:
> +
> +- [Jasmin compile test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/jasmin/test-assemble-hello-world/default.nix)
> +- [Lobster compile test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/lobster/test-can-run-hello-world.nix)
> +- [Spacy annotation test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/spacy/annotation-test/default.nix)
> +- [Libtorch test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/libtorch/test/default.nix)
> +- [Multiple tests for nanopb](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/nanopb/default.nix)

It might make sense to link to a specific git revision here. Otherwise we'll risk ending up with a bunch of dead links.
