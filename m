From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTux: explicitly link X libraries
Date: Fri, 02 Sep 2022 01:54:18 +0000
Message-ID: <188056.rc961224334@nixpkgs.nixlore.dev>
In-Reply-To: <188056.rc960453441@nixpkgs.nixlore.dev>
References: <188056@nixpkgs.nixlore.dev> <188056.rc960453441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188056#discussion_r961224334
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/supertux/default.nix b/pkgs/games/supertux/default.nix
> @@ -1,7 +1,10 @@
> [...]
> -}:
> +{ lib, stdenv, fetchurl, cmake, pkg-config
> +, boost, curl
> +, SDL2, SDL2_image
> +, libSM, libXext
> +, libpng, freetype
> +, libGLU, libGL, glew, glm
> +, openal, libogg, libvorbis }:

For a large number argument, I find grouping by categories much more readable than spreading it almost a-screen tall.
