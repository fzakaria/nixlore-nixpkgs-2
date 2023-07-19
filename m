From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 19 Jul 2023 19:30:49 +0000
Message-ID: <233581.rc1268584285@nixpkgs.nixlore.dev>
In-Reply-To: <233581.rc1265863252@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.rc1265863252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1268584285
X-GitHub-Login: SomeoneSerge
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

Sure, I'll make one and keep both: I rely on comments when navigating git blame, and issues when navigating github
