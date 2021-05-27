From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 2.0.0 -> 2.1.5
Date: Thu, 27 May 2021 00:56:49 +0000
Message-ID: <124427.rc640217014@nixpkgs.nixlore.dev>
In-Reply-To: <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
References: <124427@nixpkgs.nixlore.dev> <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124427#discussion_r640217014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,19 +1,32 @@
> -{ stdenv, fetchurl, makeWrapper, jre, makeDesktopItem, lib }:
> +{ stdenv, lib, pkgs, ... }:
> +
> +with pkgs;

It is not allowed to use pkgs like this in ``pkgs/``.
