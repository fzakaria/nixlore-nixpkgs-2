From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Sun, 01 Aug 2021 12:33:50 +0000
Message-ID: <132215.rc680504851@nixpkgs.nixlore.dev>
In-Reply-To: <132215.rc680400634@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.rc680400634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680504851
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  cmakeFlags = [
> +    "-DARITH=easy"
> +    "-DBUILD_BLS_PYTHON_BINDINGS=false"
> +    "-DBUILD_BLS_TESTS=false"
> +    "-DBUILD_BLS_BENCHMARKS=false"
> +  ];
> +
> +  CMAKE_CXX_FLAGS = "-O3 -fmax-errors=1";

I don't know why, but this seems to break the build. I will revert it.
