From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 14 Aug 2020 22:46:17 +0000
Message-ID: <95369.rc470895030@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r470895030
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -143332,7 +143373,7 @@ self: {
>  
>    "insert-ordered-containers" = callPackage
>      ({ mkDerivation, aeson, base, base-compat, hashable, lens
> -     , optics-core, optics-extra, QuickCheck, semigroupoids, semigroups

You must not override anything manually in `hackage-packages.nix`. This file gets regenerated every night and will override your changes.
You should set all version overrides in `pkgs/development/haskell-modules/configuration-common.nix`.
