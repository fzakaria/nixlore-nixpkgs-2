From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 06 Oct 2022 20:03:55 +0000
Message-ID: <194705.rc989436961@nixpkgs.nixlore.dev>
In-Reply-To: <194705.rc989416198@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev> <194705.rc989416198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r989436961
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5555,6 +5555,7 @@ with pkgs;
>    cudaPackages_11_5 = callPackage ./cuda-packages.nix { cudaVersion = "11.5"; };
>    cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaVersion = "11.6"; };
>    cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
> +  cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
>    cudaPackages_11 = cudaPackages_11_7;

Yes, but as the current version of cudnn is not compatible with version 11.8 of cuda, I've not updated the alias.

If there is a consensus, no problem to update it
