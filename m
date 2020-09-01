From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] rust: 1.45 -> 1.46.0
Date: Tue, 01 Sep 2020 12:31:09 +0000
Message-ID: <96890.rc481100954@nixpkgs.nixlore.dev>
In-Reply-To: <96890.patch.c01133316f7b@nixpkgs.nixlore.dev>
References: <96890@nixpkgs.nixlore.dev> <96890.patch.c01133316f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96890#discussion_r481100954
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9518,15 +9518,22 @@ in
>  
>    rust_1_44 = callPackage ../development/compilers/rust/1_44.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +    llvmPackages = llvmPackages_9;
>    };
>    rust_1_45 = callPackage ../development/compilers/rust/1_45.nix {

It might be nice to leave a comment explaining why the older versions are left available.
