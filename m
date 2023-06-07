From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.69.0 -> 1.70.0
Date: Wed, 07 Jun 2023 07:56:29 +0000
Message-ID: <235438.rc1221096450@nixpkgs.nixlore.dev>
In-Reply-To: <235438.patch.ff16966860a5@nixpkgs.nixlore.dev>
References: <235438@nixpkgs.nixlore.dev> <235438.patch.ff16966860a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235438#discussion_r1221096450
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16339,20 +16339,20 @@ with pkgs;
>      inherit (darwin) apple_sdk;
>    };
>  
> -  rust_1_69 = callPackage ../development/compilers/rust/1_69.nix {
> +  rust_1_70 = callPackage ../development/compilers/rust/1_70.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
>      llvm_15 = llvmPackages_15.libllvm;

llvm should be updated to 16, see https://github.com/rust-lang/rust/releases/tag/1.70.0 (internal changes)
