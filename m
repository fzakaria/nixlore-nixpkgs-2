From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Sat, 14 Jan 2023 02:56:35 +0000
Message-ID: <210324.rc1070202408@nixpkgs.nixlore.dev>
In-Reply-To: <210324.patch.db76c9e04a75@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev> <210324.patch.db76c9e04a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#discussion_r1070202408
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23491,9 +23499,15 @@ with pkgs;
> [...]
>  
>    # requires a newer Apple SDK
> -  zig = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig {
> +  zig_0_9_1 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.9.1.nix {
>      llvmPackages = llvmPackages_13;
>    };
> +  # requires a newer Apple SDK
> +  zig_0_10_0 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.10.0.nix {

```suggestion
  zig_0_10 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.10.nix {
```

Same reason.
