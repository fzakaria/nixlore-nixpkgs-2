From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 11:22:36 +0000
Message-ID: <166504.rc839494034@nixpkgs.nixlore.dev>
In-Reply-To: <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev> <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#discussion_r839494034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedink/default.nix b/pkgs/games/freedink/default.nix
> @@ -25,9 +25,10 @@ in stdenv.mkDerivation rec {
>      sha256 = "19xximbcm6506kvpf3s0q96697kmzca3yrjdr6dgphklp33zqsqr";
>    };
>  
> +  nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      SDL SDL_mixer SDL_image SDL_ttf SDL_gfx
> -    pkg-config intltool fontconfig libzip zip zlib
> +    intltool fontconfig libzip zip zlib

`intltool`
