From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Wed, 18 Jan 2023 22:53:09 +0000
Message-ID: <206995.rc1080646146@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1080531461@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1080531461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1080646146
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,48 +1,82 @@
> [...]
> +, fetchurl
> +, cmake
> +, ninja
> +, gfortran
> +, libpthreadstubs
> +, lapack
> +, blas
> +, cudatoolkit

Okay, now that makes sense.
cudaPackages is a slightly special case here because of the broad incompatibilities between versions.
I'll change it.
