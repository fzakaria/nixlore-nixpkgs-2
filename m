From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 21:02:37 +0000
Message-ID: <167016.rc843259264@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843259264
X-GitHub-Login: SomeoneSerge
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

Does it have to be `cudaPackages_11` over just `cudaPackages`?
