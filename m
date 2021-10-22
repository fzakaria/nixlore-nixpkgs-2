From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.55.0 -> 1.56.0
Date: Fri, 22 Oct 2021 00:11:05 +0000
Message-ID: <142515.rc734125990@nixpkgs.nixlore.dev>
In-Reply-To: <142515.rc734031134@nixpkgs.nixlore.dev>
References: <142515@nixpkgs.nixlore.dev> <142515.rc734031134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142515#discussion_r734125990
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12578,19 +12578,19 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
>      llvm_10 = llvmPackages_10.libllvm;
>    };
> -  rust_1_55 = callPackage ../development/compilers/rust/1_55.nix {
> +  rust_1_56 = callPackage ../development/compilers/rust/1_56.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
> -    llvm_12 = llvmPackages_12.libllvm;
> +    llvm_12 = llvmPackages_13.libllvm;

> Whoops, no. Fixed.

Doesn't seem to have changed, the force push is empty?

https://github.com/NixOS/nixpkgs/pull/142521 also changes `llvm{,Packages}` from `12` to `13` everywhere not just here.
