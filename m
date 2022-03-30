From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Wed, 30 Mar 2022 18:15:26 +0000
Message-ID: <166276.rc838834120@nixpkgs.nixlore.dev>
In-Reply-To: <166276.rc838232434@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev> <166276.rc838232434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#discussion_r838834120
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1956,10 +1956,10 @@ in {
>    cufflinks = callPackage ../development/python-modules/cufflinks { };
>  
>    cupy = callPackage ../development/python-modules/cupy {
> -    cudatoolkit = pkgs.cudatoolkit_11;
> -    cudnn = pkgs.cudnn_8_1_cudatoolkit_11;
> -    nccl = pkgs.nccl_cudatoolkit_11;
> -    cutensor = pkgs.cutensor_cudatoolkit_11;
> +    cudatoolkit = pkgs.cudatoolkit_11_4;

Hopefully someday in the future we can have a more robust solution: https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1083454974 😛
