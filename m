From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Wed, 09 Feb 2022 11:46:18 +0000
Message-ID: <155108.rc802576010@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r802576010
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    -DCMAKE_CXX_COMPILER=mpic++
> +    -DCMAKE_Fortran_COMPILER=mpif77
> +    -DTrilinos_ENABLE_Isorropia=ON
> +    -DTrilinos_ENABLE_Zoltan=ON
> +    -DTPL_ENABLE_MPI=ON
> +  '';
> +
> +in stdenv.mkDerivation rec {

```suggestion
in
stdenv.mkDerivation rec {
```
