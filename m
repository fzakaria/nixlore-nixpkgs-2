From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine update: 5.11 -> 5.12
Date: Thu, 09 Jul 2020 10:14:23 +0000
Message-ID: <92295.rc452113132@nixpkgs.nixlore.dev>
In-Reply-To: <92295.rc449875481@nixpkgs.nixlore.dev>
References: <92295@nixpkgs.nixlore.dev> <92295.rc449875481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92295#discussion_r452113132
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/staging.nix b/pkgs/misc/emulators/wine/staging.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, callPackage, wineUnstable }:
> +{ lib, stdenv, callPackage, wineUnstable }:

ok, will use `stdenv.lib` as well
