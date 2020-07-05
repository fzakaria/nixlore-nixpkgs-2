From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine update: 5.11 -> 5.12
Date: Sun, 05 Jul 2020 13:03:59 +0000
Message-ID: <92295.rc449875481@nixpkgs.nixlore.dev>
In-Reply-To: <92295.patch.ec7b6af02409@nixpkgs.nixlore.dev>
References: <92295@nixpkgs.nixlore.dev> <92295.patch.ec7b6af02409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92295#discussion_r449875481
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/staging.nix b/pkgs/misc/emulators/wine/staging.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, callPackage, wineUnstable }:
> +{ lib, stdenv, callPackage, wineUnstable }:

The other `lib` in this file are used as `stdenv.lib`, so do we want it as an extra argument for `concatMapStringsSep`?
