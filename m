From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 00:03:37 +0000
Message-ID: <167016.rc841298405@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841298405
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4424,6 +4424,21 @@ with pkgs;
> [...]
> +  cudaToolkitPackages_11_0 = callPackage ./cuda-packages.nix { cudaVersion = "11.0"; };
> +  cudaToolkitPackages_11_1 = callPackage ./cuda-packages.nix { cudaVersion = "11.1"; };
> +  cudaToolkitPackages_11_2 = callPackage ./cuda-packages.nix { cudaVersion = "11.2"; };
> +  cudaToolkitPackages_11_3 = callPackage ./cuda-packages.nix { cudaVersion = "11.3"; };
> +  cudaToolkitPackages_11_4 = callPackage ./cuda-packages.nix { cudaVersion = "11.4"; };
> +  cudaToolkitPackages_11_5 = callPackage ./cuda-packages.nix { cudaVersion = "11.5"; };
> +  cudaToolkitPackages_11_6 = callPackage ./cuda-packages.nix { cudaVersion = "11.6"; };
> +  cudaToolkitPackages = cudaToolkitPackages_11_6;

What are people's thoughts on naming this simply `cudaPackages`? AFAIU CUDA Toolkit refers to a specific set of packages that does not include CUDA-X packages like cuDNN, cuTENSOR, etc.
