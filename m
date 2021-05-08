From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: build with `gtk` with `gtkClient = true`
Date: Sat, 08 May 2021 20:57:03 +0000
Message-ID: <122134.rc628795693@nixpkgs.nixlore.dev>
In-Reply-To: <122134.patch.10f9d7d2e960@nixpkgs.nixlore.dev>
References: <122134@nixpkgs.nixlore.dev> <122134.patch.10f9d7d2e960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122134#discussion_r628795693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
> @@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
>  
>    buildInputs = [ lua5_3 zlib bzip2 curl xz gettext libiconv ]
>      ++ optionals sdlClient [ SDL SDL_mixer SDL_image SDL_ttf SDL_gfx freetype fluidsynth ]
> -    ++ optionals gtkClient [ gtk3 ]
> +    ++ optionals gtkClient [ gtk2 ]

That won't work.
