From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.25b -> 0.0.26
Date: Sat, 24 Sep 2022 22:16:34 +0000
Message-ID: <192812.rc979323005@nixpkgs.nixlore.dev>
In-Reply-To: <192812.patch.80bd40cd9d3b@nixpkgs.nixlore.dev>
References: <192812@nixpkgs.nixlore.dev> <192812.patch.80bd40cd9d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192812#discussion_r979323005
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -48,16 +48,10 @@ stdenv.mkDerivation rec {
>      "-I${libXcursor.dev}/include/X11"
>      "-I${SDL2}/include/SDL2"
>      "-I${fmt.dev}/include"
> +    "-I${freetype.dev}/include"

It still builds without this additional line.
