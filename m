From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Thu, 27 May 2021 06:21:45 +0000
Message-ID: <124398.rc640319307@nixpkgs.nixlore.dev>
In-Reply-To: <124398.rc638953468@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev> <124398.rc638953468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#discussion_r640319307
X-GitHub-Login: gvolpe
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

Probably, but this PR only intends to update the version, not refactoring everything. That should be done in a different PR IMO.
