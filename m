From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Sat, 14 Nov 2020 12:00:13 +0000
Message-ID: <103461.rc523412206@nixpkgs.nixlore.dev>
In-Reply-To: <103461.patch.6c861dc0ba08@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev> <103461.patch.6c861dc0ba08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#discussion_r523412206
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -1,17 +1,19 @@
> -{ alsaLib, cmake, fetchFromGitHub, gcc-unwrapped, gettext, glib, gtk3, harfbuzz
> -, libaio, libpcap, libpng, libxml2, makeWrapper, perl, pkgconfig, portaudio
> -, SDL2, soundtouch, stdenv, udev, wrapGAppsHook, wxGTK, zlib
> +{ alsaLib, cmake, fetchFromGitHub, fmt, gcc-unwrapped, gettext, glib, gtk3
> +, harfbuzz, libaio, libpcap, libpng, libpulseaudio, libsamplerate
> +, libxml2, makeWrapper, perl, pkgconfig, portaudio, SDL2, soundtouch
> +, stdenv, udev, wrapGAppsHook, wxGTK, zlib

Since you are already touching and reformatting this - can you make this one entry per line?

```suggestion
{ alsaLib
, cmake
, fetchFromGitHub
, fmt
, gcc-unwrapped
, gettext
, glib
, gtk3
, harfbuzz
, libaio
, libpcap
, libpng
, libpulseaudio
, libsamplerate
, libxml2
, makeWrapper
, perl
, pkgconfig
, portaudio
, SDL2
, soundtouch
, stdenv
, udev
, wrapGAppsHook
, wxGTK
, zlib
```
