From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Tue, 25 May 2021 16:13:08 +0000
Message-ID: <124398.rc638953885@nixpkgs.nixlore.dev>
In-Reply-To: <124398.patch.4ea29081fbbf@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev> <124398.patch.4ea29081fbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#discussion_r638953885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
> @@ -1,13 +1,13 @@
> -{ mkDerivation, base, containers, fetchgit, hedgehog
> -, optparse-applicative, parsec, lib, template-haskell, text
> +{ mkDerivation, base, containers, fetchgit, hedgehog, lib
> +, optparse-applicative, parsec, template-haskell, text
>  }:
>  mkDerivation {

```suggestion
}:

mkDerivation rec {
```
