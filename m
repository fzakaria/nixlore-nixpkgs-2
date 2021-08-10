From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Tue, 10 Aug 2021 01:40:30 +0000
Message-ID: <133310.rc685629244@nixpkgs.nixlore.dev>
In-Reply-To: <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r685629244
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,195 @@
> -{ lib, stdenv, fetchurl, cmake, coreutils, dbus, freetype, glib, gnused
> -, libpthreadstubs, pango, pkg-config, libpulseaudio, which }:
> +{ lib, stdenv, fetchFromGitHub, fetchurl, fetchzip
> +, autoconf, automake, autoreconfHook, bash, clang, dos2unix, file, gzip, perl
> +, pkg-config
> +, alsaLib, coreutils, freetype, glib, glibc, gnugrep, libpulseaudio, libtool

```suggestion
, alsa-lib, coreutils, freetype, glib, glibc, gnugrep, libpulseaudio, libtool
```
