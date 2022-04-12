From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 15:51:58 +0000
Message-ID: <168380.rc848598790@nixpkgs.nixlore.dev>
In-Reply-To: <168380.patch.2e5cb6f4d66f@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.patch.2e5cb6f4d66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848598790
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8325,6 +8325,16 @@ with pkgs;
>  
>    nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
>  
> +  nvidia-thrust = callPackage ../development/libraries/nvidia-thrust { };

I'm not familiar with Thrust. Is it part of CUDA Toolkit? Should it go in `cudaPackages`?
