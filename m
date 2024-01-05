From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Fri, 05 Jan 2024 23:23:51 +0000
Message-ID: <244062.rc1443517913@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1443517913
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +, graphviz
> +, verilog
> +, verilator
> +, gmpxx
> +, buddy
> +, bash
> +  # 32bit Clang with a supported major version
> +, clangFrontends ? [ pkgsi686Linux.llvmPackages_7 pkgsi686Linux.llvmPackages_8 pkgsi686Linux.llvmPackages_10 pkgsi686Linux.llvmPackages_11 pkgsi686Linux.llvmPackages_12 pkgsi686Linux.llvmPackages_13 pkgsi686Linux.llvmPackages_16 ]

```suggestion
, clangFrontends ? [ pkgsi686Linux.llvmPackages_8 pkgsi686Linux.llvmPackages_10 pkgsi686Linux.llvmPackages_11 pkgsi686Linux.llvmPackages_12 pkgsi686Linux.llvmPackages_13 pkgsi686Linux.llvmPackages_16 ]
```

LLVM 7 is gone.
