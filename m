From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unvanquished: workaround NVidia proprietary driver bug
Date: Mon, 14 Jun 2021 18:05:14 +0000
Message-ID: <126647.rc651164649@nixpkgs.nixlore.dev>
In-Reply-To: <126647.patch.bce8f178d86e@nixpkgs.nixlore.dev>
References: <126647@nixpkgs.nixlore.dev> <126647.patch.bce8f178d86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126647#discussion_r651164649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -1,7 +1,7 @@
> -{ lib, stdenv, fetchzip, fetchurl, fetchFromGitHub, buildFHSUserEnv
> -, runCommandNoCC, makeDesktopItem, copyDesktopItems, gcc, cmake, gmp
> -, libGL, zlib, ncurses, geoip, lua5, nettle, curl, SDL2, freetype, glew
> -, openal, libopus, opusfile, libogg, libvorbis, libjpeg, libwebp, libpng
> +{ lib, stdenv, fetchzip, fetchFromGitHub, buildFHSUserEnv, makeDesktopItem
> +, copyDesktopItems, gcc, cmake, gmp , libGL, zlib, ncurses, geoip, lua5
> +, nettle, curl, SDL2, freetype, glew , openal, libopus, opusfile, libogg
> +, libvorbis, libjpeg, libwebp, libpng

Please in the future do not reflow inputs. It makes reviewing the changes harder.
