From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Sun, 21 Aug 2022 11:53:46 +0000
Message-ID: <187713.rc950833349@nixpkgs.nixlore.dev>
In-Reply-To: <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev> <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#discussion_r950833349
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, cmake, makeWrapper, openal, fluidsynth
>  , soundfont-fluid, libGL, SDL2, bzip2, zlib, libjpeg, libsndfile, mpg123
> -, game-music-emu, pkg-config, copyDesktopItems, makeDesktopItem }:
> +, game-music-emu, pkg-config, copyDesktopItems, makeDesktopItem, kdialog }:

```suggestion
, game-music-emu, pkg-config, copyDesktopItems, makeDesktopItem, plasma5Packages }:
```
