From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 11.3o -> 12.0u
Date: Sun, 21 Aug 2022 01:35:06 +0000
Message-ID: <187634.rc950771965@nixpkgs.nixlore.dev>
In-Reply-To: <187634.patch.57e87cc0db82@nixpkgs.nixlore.dev>
References: <187634@nixpkgs.nixlore.dev> <187634.patch.57e87cc0db82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187634#discussion_r950771965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
> @@ -1,20 +1,27 @@
> -{ lib, stdenv, fetchFromGitHub, SDL, SDL_ttf, SDL_gfx, SDL_mixer, autoreconfHook,
> -  libpng, glew, makeDesktopItem }:
> +{ lib, stdenv, fetchFromGitHub, SDL, SDL_ttf, SDL_gfx, SDL_mixer, libpng,
> +  glew, dejavu_fonts, makeDesktopItem }:

```suggestion
{ lib, stdenv, fetchFromGitHub, SDL, SDL_ttf, SDL_gfx, SDL_mixer, libpng
, glew, dejavu_fonts, makeDesktopItem }:
```
