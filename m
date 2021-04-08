From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: add readline, fix man build, refactor fetch
Date: Thu, 08 Apr 2021 23:25:30 +0000
Message-ID: <118256.rc610195139@nixpkgs.nixlore.dev>
In-Reply-To: <118256.rc610056356@nixpkgs.nixlore.dev>
References: <118256@nixpkgs.nixlore.dev> <118256.rc610056356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118256#discussion_r610195139
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/fvwm/default.nix b/pkgs/applications/window-managers/fvwm/default.nix
> @@ -1,27 +1,38 @@
> [...]
> -, lib, stdenv, fetchurl, pkg-config
> -, cairo, fontconfig, freetype, libXft, libXcursor, libXinerama
> -, libXpm, libXt, librsvg, libpng, fribidi, perl
> -, libstroke ? null
> -}:
> -
> -assert gestures -> libstroke != null;
> +{ autoreconfHook, autoconf, automake, enableGestures ? false, lib, stdenv

Done.
