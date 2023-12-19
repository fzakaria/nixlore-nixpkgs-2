From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Tue, 19 Dec 2023 16:31:00 +0000
Message-ID: <257780.rc1431663841@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1431663841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
> @@ -0,0 +1,293 @@
> [...]
> +    [ boost ffmpeg gettext glew ilmbase
> +      freetype libjpeg libpng libsamplerate libsndfile libtiff libwebp
> +      opencolorio openexr openimageio openjpeg python zlib zstd fftw fftwFloat jemalloc
> +      alembic
> +      (opensubdiv.override { inherit cudaSupport; })
> +      tbb
> +      gmp
> +      pugixml

We should be consistent and put each package on its own line
