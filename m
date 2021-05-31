From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Mon, 31 May 2021 06:38:08 +0000
Message-ID: <124398.rc642245115@nixpkgs.nixlore.dev>
In-Reply-To: <124398.rc638953468@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev> <124398.rc638953468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#discussion_r642245115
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

Dude. You're asking me to fix `cabal2nix`, which has nothing to do with this PR. The `update.sh` was originally adapted from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/purescript/spago/update.sh 

If it's so much easier you can surely put up a PR to "do it properly" later on. Now can you please stop the BS and unblock this PR that only updates the version? Thanks.
