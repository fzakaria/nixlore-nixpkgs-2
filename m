From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: cleanup
Date: Fri, 18 Aug 2023 14:14:09 +0000
Message-ID: <249902.rc1298504234@nixpkgs.nixlore.dev>
In-Reply-To: <249902.patch.b3e88d6573fe@nixpkgs.nixlore.dev>
References: <249902@nixpkgs.nixlore.dev> <249902.patch.b3e88d6573fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249902#discussion_r1298504234
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
> @@ -1,43 +1,96 @@
> -{ lib, fetchurl, makeWrapper, patchelf, pkgs, stdenv, SDL, libglvnd, libogg, libvorbis, curl, openal }:
> +{ copyDesktopItems
> +, autoPatchelfHook
> +, curl
> +, fetchzip
> +, lib

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md the very last line:
"Arguments should be listed in the order they are used, with the exception of lib, which always goes first."

Shouldn't lib be the first argument ?
