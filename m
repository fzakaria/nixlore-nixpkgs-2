From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.6.6 -> 3.0.1
Date: Mon, 13 Jun 2022 08:24:19 +0000
Message-ID: <177222.rc895453446@nixpkgs.nixlore.dev>
In-Reply-To: <177222.rc894988988@nixpkgs.nixlore.dev>
References: <177222@nixpkgs.nixlore.dev> <177222.rc894988988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177222#discussion_r895453446
X-GitHub-Login: cmm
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

I agree (that's the one I use), but:

- the gtk3 client is also pretty buggy
- I don't think changing defaults is in scope of a lowly upgrade PR
