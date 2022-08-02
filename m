From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Tue, 02 Aug 2022 01:18:33 +0000
Message-ID: <179912.rc935031639@nixpkgs.nixlore.dev>
In-Reply-To: <179912.patch.b139e331a40b@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev> <179912.patch.b139e331a40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#discussion_r935031639
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5192,6 +5192,7 @@ with pkgs;
>    cudaPackages_11_4 = callPackage ./cuda-packages.nix { cudaVersion = "11.4"; };
>    cudaPackages_11_5 = callPackage ./cuda-packages.nix { cudaVersion = "11.5"; };
>    cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaVersion = "11.6"; };
> +  cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
>    cudaPackages_11 = cudaPackages_11_6;

Is it really not possible to bump `cudatoolkit` and `cudatoolkit_11` without cuda-samples?
