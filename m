From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Sat, 06 Mar 2021 20:07:16 +0000
Message-ID: <115121.rc588925069@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588925069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, autoreconfHook, fetchFromGitHub, ffmpeg, freetype, libGLU
> +, libjack2, liblo, libX11, libXv, pkg-config, portmidi, xorg }:
> +stdenv.mkDerivation rec {

```suggestion
, libjack2, liblo, libX11, libXv, pkg-config, portmidi, xorg }:

stdenv.mkDerivation rec {
```
