From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: remove poppler_gi variant
Date: Tue, 28 Mar 2023 14:07:15 +0000
Message-ID: <223577.rc1150682660@nixpkgs.nixlore.dev>
In-Reply-To: <223577.rc1150649628@nixpkgs.nixlore.dev>
References: <223577@nixpkgs.nixlore.dev> <223577.rc1150649628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223577#discussion_r1150682660
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -114019,7 +114019,7 @@ self: {
>    "gi-poppler" = callPackage
>      ({ mkDerivation, base, bytestring, Cabal, containers, gi-cairo
>       , gi-gio, gi-glib, gi-gobject, haskell-gi, haskell-gi-base
> -     , haskell-gi-overloading, poppler_gi, text, transformers
> +     , haskell-gi-overloading, poppler, text, transformers

https://github.com/NixOS/cabal2nix/blob/4541e7090bd30063db086e6e9c3dc1dbcf8526a8/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L142
