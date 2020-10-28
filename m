From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame2016: fix build with Make 4.3
Date: Wed, 28 Oct 2020 16:34:34 +0000
Message-ID: <101949.rc513591552@nixpkgs.nixlore.dev>
In-Reply-To: <101949.rc513588118@nixpkgs.nixlore.dev>
References: <101949@nixpkgs.nixlore.dev> <101949.rc513588118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101949#discussion_r513591552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -1,9 +1,50 @@
> -{ stdenv, fetchgit, fetchFromGitHub, fetchFromGitLab, cmake, pkgconfig, makeWrapper, python27, python37, retroarch
> -, alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
> -, ffmpeg_3, pcre, libevdev, libpng, libjpeg, libzip, udev, libvorbis, snappy, which, hexdump
> -, miniupnpc, sfml, xorg, zlib, nasm, libpcap, boost, icu, openssl
> -, buildPackages }:
> -
> +{ stdenv

I agree with you but not probably not one per line. :)
