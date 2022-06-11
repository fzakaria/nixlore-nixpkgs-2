From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.6.6 -> 3.0.1
Date: Sat, 11 Jun 2022 07:17:24 +0000
Message-ID: <177222.rc894988988@nixpkgs.nixlore.dev>
In-Reply-To: <177222.patch.9ae248d5ba3d@nixpkgs.nixlore.dev>
References: <177222@nixpkgs.nixlore.dev> <177222.patch.9ae248d5ba3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177222#discussion_r894988988
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, lua5_3, pkg-config, python3
> -, zlib, bzip2, curl, xz, gettext, libiconv
> -, sdlClient ? true, SDL, SDL_mixer, SDL_image, SDL_ttf, SDL_gfx, freetype, fluidsynth
> +, zlib, bzip2, curl, xz, gettext, libiconv, icu
> +, sdlClient ? true, SDL2, SDL2_mixer, SDL2_image, SDL2_ttf, SDL2_gfx, freetype, fluidsynth

The sdl2 client seem to be marked as experimental on the website, in fact it's quite buggy on sway. Maybe it's better to enable the gtk3 client instead or both of them simultaneously?
