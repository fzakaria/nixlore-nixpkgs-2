From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-mpi: init at 2021.8.0
Date: Mon, 22 May 2023 23:25:52 +0000
Message-ID: <223471.rc1201292570@nixpkgs.nixlore.dev>
In-Reply-To: <223471.patch.b0d3c22d75bd@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev> <223471.patch.b0d3c22d75bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471#discussion_r1201292570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -142,10 +142,15 @@ in stdenvNoCC.mkDerivation ({
>  
>      # CMake config
>      cp -r opt/intel/oneapi/mkl/${mklVersion}/lib/cmake $out/lib
> +
> +    # pkgconfig
> +    # sdl: library for choosing mkl threading library at runtime

those comments are bit silly but well, not important
