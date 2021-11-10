From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Wed, 10 Nov 2021 09:08:23 +0000
Message-ID: <144708.rc746378536@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r746378536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -1,40 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, fetchzip
> -, libjack2, alsa-lib, freetype, libX11, libXrandr, libXinerama, libXext, libXcursor
> -, libGL, python3, ncurses, libusb1
> -, gtk3, webkitgtk, curl, xvfb-run, makeWrapper
> +{ lib,
> +  stdenv,
> +  fetchFromGitHub, fetchzip, # For vst-sdk
> +  cmake, pkg-config, ninja,

```suggestion
{ lib,
, stdenv
, fetchFromGitHub, fetchzip
, cmake, pkg-config, ninja
```
and so on
