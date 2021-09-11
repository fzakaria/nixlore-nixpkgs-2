From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduke32: implement proper macOS support
Date: Sat, 11 Sep 2021 22:56:09 +0000
Message-ID: <137447.rc706701190@nixpkgs.nixlore.dev>
In-Reply-To: <137447.patch.acdec49e965b@nixpkgs.nixlore.dev>
References: <137447@nixpkgs.nixlore.dev> <137447.patch.acdec49e965b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137447#discussion_r706701190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenv, fetchurl, makeWrapper, pkg-config, nasm, makeDesktopItem
>  , alsa-lib, flac, gtk2, libvorbis, libvpx, libGLU, libGL
> -, SDL2, SDL2_mixer }:
> +, SDL2, SDL2_mixer
> +, darwin }:

```suggestion
, AGL, Cocoa, GLUT, OpenGL
}:
```
