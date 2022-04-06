From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Wed, 06 Apr 2022 06:35:47 +0000
Message-ID: <167016.rc843515906@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc843259264@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc843259264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843515906
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -5,7 +5,7 @@
>  , openvdb, libXxf86vm, tbb, alembic
>  , zlib, zstd, fftw, opensubdiv, freetype, jemalloc, ocl-icd, addOpenGLRunpath
>  , jackaudioSupport ? false, libjack2
> -, cudaSupport ? config.cudaSupport or false, cudatoolkit_11
> +, cudaSupport ? config.cudaSupport or false, cudaPackages_11 ? {}

No, I just did not want to change it, thinking there might have been a reason for it.
