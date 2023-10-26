From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:22:02 +0000
Message-ID: <257780.rc1372776691@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372776691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +      "-DWITH_INSTALL_PORTABLE=OFF"
> +      "-DWITH_FFTW3=ON"
> +      "-DWITH_SDL=OFF"
> +      "-DWITH_OPENCOLORIO=ON"
> +      "-DWITH_OPENSUBDIV=ON"
> +      "-DPYTHON_LIBRARY=${python.libPrefix}"
> +      "-DPYTHON_LIBPATH=${python}/lib"
> +      "-DPYTHON_INCLUDE_DIR=${python}/include/${python.libPrefix}"

```suggestion
      "-DPYTHON_INCLUDE_DIR=${python.includeDir}"
```
