From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Tue, 15 Mar 2022 04:15:37 +0000
Message-ID: <153542.rc826566023@nixpkgs.nixlore.dev>
In-Reply-To: <153542.rc822124284@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.rc822124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r826566023
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -119,6 +119,12 @@ stdenv.mkDerivation rec {
> [...]
>        done
>        mv pkg/builds/cuda_nvcc/nvvm $out/nvvm
> +
> +      mv pkg/builds/cuda_sanitizer_api $out/cuda_sanitizer_api
> +      ln -s $out/cuda_sanitizer_api/compute-sanitizer/compute-sanitizer $out/bin/compute-sanitizer
> +
> +      mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
> +      mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64

Ok, no need to worry about it then!
