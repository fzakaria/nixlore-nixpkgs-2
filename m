From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Tue, 18 Jul 2023 02:08:55 +0000
Message-ID: <233581.rc1266098162@nixpkgs.nixlore.dev>
In-Reply-To: <233581.patch.251d3166c5b7@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.patch.251d3166c5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1266098162
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/extension.nix b/pkgs/development/compilers/cudatoolkit/extension.nix
> @@ -36,12 +36,37 @@ final: prev: let
>      in
>      buildCudaToolkitPackage attrs';
>  
> -  cudaFlags = final.callPackage ./flags.nix {};
> +  cudaFlags = final.callPackage ./flags.nix { };

nit: let's avoid polluting the git blame here
