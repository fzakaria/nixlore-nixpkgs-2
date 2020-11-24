From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Tue, 24 Nov 2020 20:18:02 +0000
Message-ID: <93196.rc529852723@nixpkgs.nixlore.dev>
In-Reply-To: <93196.patch.88613862a589@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.patch.88613862a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r529852723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,8 +1,9 @@
> -{ fetchurl, mkDerivation, fetchpatch, stdenv, lib, pkgconfig, autoreconfHook, wrapGAppsHook
> +{ fetchurl, texinfo, fetchgit, mkDerivation, fetchpatch, stdenv, lib, pkgconfig, autoreconfHook, wrapGAppsHook
>  , libgpgerror, libassuan, qtbase, wrapQtAppsHook
>  , ncurses, gtk2, gcr
> +, callPackage, pkgs

Please don't pass in pkgs.
