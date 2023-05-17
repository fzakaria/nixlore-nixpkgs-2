From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Wed, 17 May 2023 06:57:35 +0000
Message-ID: <229867.rc1196029509@nixpkgs.nixlore.dev>
In-Reply-To: <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1196029509
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18625,6 +18625,10 @@ with pkgs;
>        else llvmPackages.stdenv;
>    };
>  
> +  moon = callPackage ../development/tools/build-managers/moon/default.nix {
> +      inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
> +   };
> +

```suggestion
  moon = callPackage ../development/tools/build-managers/moon/default.nix { };
```
