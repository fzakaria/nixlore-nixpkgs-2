From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypre: init at 2.28.0, add as a dependency to petsc
Date: Sat, 15 Jul 2023 21:46:43 +0000
Message-ID: <240611.rc1264574777@nixpkgs.nixlore.dev>
In-Reply-To: <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
References: <240611@nixpkgs.nixlore.dev> <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240611#discussion_r1264574777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, lapack
> +, openssh
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hypre";
> +  version = "2.28.0";
> +  # For version info for PETSc, see petsc/config/BuildSystem/config/packages/hypre.py

I am not sure what the comment should tell us. This package will receive updates if there are ones nad if petsc needs a specific version we should work with overrides/asserts.
