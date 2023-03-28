From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: remove poppler_gi variant
Date: Tue, 28 Mar 2023 13:50:43 +0000
Message-ID: <223577.rc1150649628@nixpkgs.nixlore.dev>
In-Reply-To: <223577.patch.4fbffe0a9f09@nixpkgs.nixlore.dev>
References: <223577@nixpkgs.nixlore.dev> <223577.patch.4fbffe0a9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223577#discussion_r1150649628
X-GitHub-Login: SuperSandro2000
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

@NixOS/haskell does this need some update in the tooling?
