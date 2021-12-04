From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sat, 04 Dec 2021 06:07:29 +0000
Message-ID: <148550.rc762391347@nixpkgs.nixlore.dev>
In-Reply-To: <148550.rc762389828@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.rc762389828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r762391347
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/2.93.nix b/pkgs/applications/misc/blender/2.93.nix
> @@ -0,0 +1,165 @@
> [...]
> +, glew, gmp, ilmbase, jemalloc, libharu, libjpeg, libpng
> +, libsamplerate, libsndfile, libtiff, opencolorio, openexr
> +, openimagedenoise, openimageio2, openjpeg, opensubdiv
> +, potrace, pugixml, python3, tbb, zlib
> +
> +# Linux specific:
> +, libGL, libGLU, libX11, libXext, libXi, libXrender, libXxf86vm
> +, openxr-loader, openvdb, openal, ocl-icd

Note that this should be in `default.nix` instead of `2.93.nix` i assume.
