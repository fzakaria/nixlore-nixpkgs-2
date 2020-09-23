From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] rust: 1.45 -> 1.46.0
Date: Wed, 23 Sep 2020 14:31:06 +0000
Message-ID: <96890.rc493641302@nixpkgs.nixlore.dev>
In-Reply-To: <96890.rc481100954@nixpkgs.nixlore.dev>
References: <96890@nixpkgs.nixlore.dev> <96890.rc481100954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96890#discussion_r493641302
X-GitHub-Login: basvandijk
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

Done
