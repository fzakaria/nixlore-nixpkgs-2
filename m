From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafx2: 2.4.2035 -> 2.8.3091
Date: Thu, 04 May 2023 04:38:09 +0000
Message-ID: <226785.rc1184533075@nixpkgs.nixlore.dev>
In-Reply-To: <226785.rc1183741828@nixpkgs.nixlore.dev>
References: <226785@nixpkgs.nixlore.dev> <226785.rc1183741828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226785#discussion_r1184533075
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
> @@ -1,29 +1,23 @@
> -{ lib, stdenv, fetchurl, SDL, SDL_image, SDL_ttf, zlib, libpng, pkg-config, lua5 }:
> +{ lib, stdenv, fetchurl, SDL, SDL_image, SDL_ttf, zlib
> +, libpng, libtiff, pkg-config, lua5, fontconfig
> +}:

Done.
