From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 27 Oct 2023 04:58:28 +0000
Message-ID: <257780.rc1374073155@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1372776691@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1372776691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1374073155
X-GitHub-Login: the-furry-hubofeverything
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

```
error: attribute 'includeDir' missing

       at /nix/store/szlv9cpcr7s5l013i9wq254r5q6qppby-source/pkgs/applications/misc/blender/derivation.nix:153:31:

          152|       "-DPYTHON_LIBPATH=${python}/lib"
          153|       "-DPYTHON_INCLUDE_DIR=${python.includeDir}"
             |                               ^
          154|       "-DPYTHON_VERSION=${python.pythonVersion}"
 ```
