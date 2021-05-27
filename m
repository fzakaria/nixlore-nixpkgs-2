From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Thu, 27 May 2021 03:03:15 +0000
Message-ID: <124398.rc640254878@nixpkgs.nixlore.dev>
In-Reply-To: <124398.rc638953468@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev> <124398.rc638953468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#discussion_r640254878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
> @@ -1,13 +1,13 @@
> [...]
> +, optparse-applicative, parsec, template-haskell, text
>  }:
>  mkDerivation {
>    pname = "dconf2nix";
> -  version = "0.0.7";
> +  version = "0.0.8";
>    src = fetchgit {
>      url = "https://github.com/gvolpe/dconf2nix.git";

That script can entirely be replaced with nix-update.
