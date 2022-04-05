From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 19:38:07 +0000
Message-ID: <167016.rc843193931@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843193931
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4610,59 +4609,24 @@ with pkgs;
> [...]
> +  cudaPackages_11_3 = callPackage ./cuda-packages.nix { cudaVersion = "11.3"; };
> +  cudaPackages_11_4 = callPackage ./cuda-packages.nix { cudaVersion = "11.4"; };
> +  cudaPackages_11_5 = callPackage ./cuda-packages.nix { cudaVersion = "11.5"; };
> +  cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaVersion = "11.6"; };
> +  cudaPackages_11 = cudaPackages_11_6;
> +  cudaPackages = cudaPackages_11;
> +
> +  # TODO: move to alias

If no one is using these after this PR, I say we just drop 'em.
