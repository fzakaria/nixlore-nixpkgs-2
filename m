From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTux: explicitly link X libraries
Date: Thu, 01 Sep 2022 09:55:43 +0000
Message-ID: <188056.rc960453777@nixpkgs.nixlore.dev>
In-Reply-To: <188056.patch.092c7cd3fc22@nixpkgs.nixlore.dev>
References: <188056@nixpkgs.nixlore.dev> <188056.patch.092c7cd3fc22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188056#discussion_r960453777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/supertux/default.nix b/pkgs/games/supertux/default.nix
> @@ -14,8 +17,13 @@ stdenv.mkDerivation rec {
> [...]
> -    libpng freetype glm
> +  buildInputs = [
> +    boost curl
> +    SDL2 SDL2_image
> +    libSM libXext
> +    libpng freetype
> +    libGL libGLU glew glm
> +    openal libogg libvorbis

```suggestion
    boost
    curl
    SDL2
    SDL2_image
    libSM
    libXext
    libpng
    freetype
    libGL
    libGLU
    glew
    glm
    openal
    libogg
    libvorbis
```
