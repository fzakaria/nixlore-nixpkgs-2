From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Wed, 22 Feb 2023 18:00:31 +0000
Message-ID: <217367.rc1114729640@nixpkgs.nixlore.dev>
In-Reply-To: <217367@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#discussion_r1114729640
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6365,7 +6365,7 @@ with pkgs;
>    cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaVersion = "11.6"; };
>    cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
>    cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
> -  cudaPackages_11 = cudaPackages_11_7;
> +  cudaPackages_11 = cudaPackages_11_8;

Why does this belong in this PR? Can't we do it separately?
