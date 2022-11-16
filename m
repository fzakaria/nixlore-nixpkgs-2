From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: alpha28 -> alpha34
Date: Wed, 16 Nov 2022 09:46:54 +0000
Message-ID: <181097.rc1023763496@nixpkgs.nixlore.dev>
In-Reply-To: <181097.patch.8b713a995863@nixpkgs.nixlore.dev>
References: <181097@nixpkgs.nixlore.dev> <181097.patch.8b713a995863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181097#discussion_r1023763496
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -40,7 +49,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs = [
> -    openal curl libogg libvorbis SDL2 SDL2_image zlib
> +    openal curl libogg libvorbis SDL2 SDL2_image zlib clang

```suggestion
    openal curl libogg libvorbis libtheora SDL2 SDL2_image zlib clang
```
