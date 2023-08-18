From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: cleanup
Date: Fri, 18 Aug 2023 14:17:59 +0000
Message-ID: <249902.rc1298508440@nixpkgs.nixlore.dev>
In-Reply-To: <249902.rc1298504234@nixpkgs.nixlore.dev>
References: <249902@nixpkgs.nixlore.dev> <249902.rc1298504234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249902#discussion_r1298508440
X-GitHub-Login: drupol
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

I wasn't aware this was written somewhere. I'm going to update and comply to the guidelines.
