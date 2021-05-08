From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: build with `gtk` with `gtkClient = true`
Date: Sat, 08 May 2021 21:03:16 +0000
Message-ID: <122134.rc628796283@nixpkgs.nixlore.dev>
In-Reply-To: <122134.rc628795693@nixpkgs.nixlore.dev>
References: <122134@nixpkgs.nixlore.dev> <122134.rc628795693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122134#discussion_r628796283
X-GitHub-Login: fricklerhandwerk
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

I'm confused where that line even came from, it obviously doesn't make any sense and I can't remember adding it... My brain sometimes produces weird bugs.

Thanks for pointing out.
