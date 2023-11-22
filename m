From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 22 Nov 2023 18:03:46 +0000
Message-ID: <259068.rc1402491050@nixpkgs.nixlore.dev>
In-Reply-To: <259068.patch.b77b6d1bf8b4@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.patch.b77b6d1bf8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1402491050
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -31,27 +34,42 @@ buildPythonPackage rec {
> [...]
>    ] ++ lib.optionals cudaSupport [
>      cudaPackages.libcurand.dev
>      cudaPackages.libcurand.lib
>      cudaPackages.cuda_cudart # cuda_runtime.h and libraries
>      cudaPackages.cuda_cccl.dev # <thrust/*>
>      cudaPackages.cuda_nvtx.dev
>      cudaPackages.cuda_nvtx.lib # -llibNVToolsExt
> +    cudaPackages.cudatoolkit

Marking as a place `cudatoolkit` was added
