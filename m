From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Mon, 17 Jul 2023 20:26:53 +0000
Message-ID: <233581.rc1265863252@nixpkgs.nixlore.dev>
In-Reply-To: <233581.patch.251d3166c5b7@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.patch.251d3166c5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1265863252
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/saxpy/default.nix b/pkgs/development/compilers/cudatoolkit/saxpy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cuda_cccl
> +  ];
> +  nativeBuildInputs = [
> +    cmake
> +
> +    # NOTE: this needs to be pkgs.buildPackages.cudaPackages_XX_Y.cuda_nvcc for
> +    # cross-compilation to work. This should work automatically once we move to
> +    # spliced scopes. Delete this comment once that happens

Nit: Would you mind making an issue for that and putting a link to it here? I feel like that gives a better way to track issues than inline comments.
