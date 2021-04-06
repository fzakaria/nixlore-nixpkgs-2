From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: add readline, fix man build, refactor fetch
Date: Tue, 06 Apr 2021 12:17:55 +0000
Message-ID: <118256.rc607796300@nixpkgs.nixlore.dev>
In-Reply-To: <118256.rc605739795@nixpkgs.nixlore.dev>
References: <118256@nixpkgs.nixlore.dev> <118256.rc605739795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118256#discussion_r607796300
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/fvwm/default.nix b/pkgs/applications/window-managers/fvwm/default.nix
> @@ -1,28 +1,46 @@
> [...]
> -, lib, stdenv, fetchurl, pkg-config
> -, cairo, fontconfig, freetype, libXft, libXcursor, libXinerama
> -, libXpm, libXt, librsvg, libpng, fribidi, perl
> -, libstroke ? null
> -}:
> +{ autoconf, automake, gestures ? false, lib, stdenv, fetchFromGitHub, pkg-config
> +, cairo, fontconfig, freetype, libXft, libXcursor, libXinerama, libXpm, libXt
> +, librsvg, libpng, fribidi, perl, libstroke ? null, readline, libxslt }:

Done.
