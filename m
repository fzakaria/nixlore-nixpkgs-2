From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypre: init at 2.28.0, add as a dependency to petsc
Date: Sat, 15 Jul 2023 21:44:51 +0000
Message-ID: <240611.rc1264572891@nixpkgs.nixlore.dev>
In-Reply-To: <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
References: <240611@nixpkgs.nixlore.dev> <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240611#discussion_r1264572891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  cmakeFlags = [
> +    "-DHYPRE_BUILD_TESTS=ON"
> +    "-DHYPRE_ENABLE_HYPRE_BLAS=OFF"
> +    "-DHYPRE_ENABLE_HYPRE_LAPACK=OFF"
> +  ];
> +
> +  doCheck = true;
> +  # Checks taken from the global Makefile, target `check`

Why can't we run make check?
