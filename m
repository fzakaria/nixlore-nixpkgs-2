From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxelands: 1512.00 -> 1704.00
Date: Tue, 24 Nov 2020 09:18:34 +0000
Message-ID: <104705.rc529331803@nixpkgs.nixlore.dev>
In-Reply-To: <104705.rc529227892@nixpkgs.nixlore.dev>
References: <104705@nixpkgs.nixlore.dev> <104705.rc529227892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104705#discussion_r529331803
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/voxelands/default.nix b/pkgs/games/voxelands/default.nix
> @@ -17,12 +34,24 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    cmake irrlicht libpng bzip2 libjpeg sqlite
> -    libXxf86vm libGLU libGL openal libvorbis xlibsWrapper pkgconfig
> +    bzip2
> +    cmake

Addressed in 45f32f9e82b79d49c1b11e1c4630463cbde14168
