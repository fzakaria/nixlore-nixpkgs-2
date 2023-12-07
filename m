From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:36:06 +0000
Message-ID: <258614.rc1418160442@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418160442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/llvm/default.nix b/pkgs/development/compilers/llvm/17/llvm/default.nix
> @@ -0,0 +1,400 @@
> [...]
> +, enableManpages ? false
> +, enableSharedLibraries ? !stdenv.hostPlatform.isStatic
> +, enablePFM ? stdenv.isLinux /* PFM only supports Linux */
> +  # broken for Ampere eMAG 8180 (c2.large.arm on Packet) #56245
> +  # broken for the armv7l builder
> +  && !stdenv.hostPlatform.isAarch
> +, enablePolly ? true
> +} @args:

```suggestion
}:
```
