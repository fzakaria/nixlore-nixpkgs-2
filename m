From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {jam,ftjam}: set target-specific macros correctly when cross compiling
Date: Sat, 10 Sep 2022 15:58:59 +0000
Message-ID: <190248.rc967671486@nixpkgs.nixlore.dev>
In-Reply-To: <190248.patch.60f2de820d4f@nixpkgs.nixlore.dev>
References: <190248@nixpkgs.nixlore.dev> <190248.patch.60f2de820d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190248#discussion_r967671486
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
> @@ -1,7 +1,9 @@
> -{ lib, stdenv, fetchurl, bison, buildPackages }:
> +{ lib, stdenv, fetchurl, bison, buildPackages, pkgsBuildTarget }:

Where is the patch on `all-packages.nix`?
