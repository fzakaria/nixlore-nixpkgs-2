From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 17:02:10 +0000
Message-ID: <229852.rc1185282498@nixpkgs.nixlore.dev>
In-Reply-To: <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev> <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#discussion_r1185282498
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14592,8 +14592,8 @@ with pkgs;
>    };
>  
>    clang-analyzer = callPackage ../development/tools/analysis/clang-analyzer {
> -    llvmPackages = llvmPackages_latest;
> -    inherit (llvmPackages_latest) clang;
> +    llvmPackages = llvmPackages_14;
> +    inherit (llvmPackages_14) clang;

Ditto with this package; just another wrapper.

```suggestion
```
