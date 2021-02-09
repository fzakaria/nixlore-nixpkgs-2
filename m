From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elm-format: 0.8.4 -> 0.8.5
Date: Tue, 09 Feb 2021 08:48:41 +0000
Message-ID: <112457.rc572695218@nixpkgs.nixlore.dev>
In-Reply-To: <112457.patch.bdf0239c3f83@nixpkgs.nixlore.dev>
References: <112457@nixpkgs.nixlore.dev> <112457.patch.bdf0239c3f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112457#discussion_r572695218
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
> @@ -1,40 +1,40 @@
> [...]
> -, QuickCheck, quickcheck-io, split, lib, tasty, tasty-golden
> -, tasty-hunit, tasty-quickcheck, text
> +{ mkDerivation, ansi-wl-pprint, avh4-lib, base, bimap, cmark
> +, containers, elm-format-lib, elm-format-test-lib, fetchgit, json
> +, lib, mtl, optparse-applicative, parsec, QuickCheck, quickcheck-io
> +, relude, tasty, tasty-hspec, tasty-hunit, tasty-quickcheck, text
>  }:
>  mkDerivation {

we can use `rec` here for recursive...

```suggestion
mkDerivation rec {
```
