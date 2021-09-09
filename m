From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Thu, 09 Sep 2021 20:55:53 +0000
Message-ID: <136655.rc705692273@nixpkgs.nixlore.dev>
In-Reply-To: <136655.rc705200667@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev> <136655.rc705200667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#discussion_r705692273
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
> @@ -56,5 +57,19 @@ in rec {
>      gcc = gcc9;
>    };
>  
> +  cudatoolkit_11_3 = common {
> +    version = "11.3.1";
> +    url = "https://developer.download.nvidia.com/compute/cuda/11.3.1/local_installers/cuda_11.3.1_465.19.01_linux.run";
> +    sha256 = "sha256:0d19pwcqin76scbw1s5kgj8n0z1p4v1hyfldqmamilyfxycfm4xd";

Done in https://github.com/NixOS/nixpkgs/pull/136655/commits/09b33fe7b4412dad09a7aecd95bbe54364b71567.
