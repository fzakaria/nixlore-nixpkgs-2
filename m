From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_7: misc improvements for lldClang
Date: Mon, 26 Apr 2021 22:32:47 +0000
Message-ID: <120790.c827185045@nixpkgs.nixlore.dev>
In-Reply-To: <120790@nixpkgs.nixlore.dev>
References: <120790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120790#issuecomment-827185045
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120790` at 03a58636 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- clang-sierraHack
- clang-sierraHack-stdenv
- darwin.binutils
- darwin.binutils-unwrapped
- darwin.cctools
- darwin.maloader
- jucipp
- macdylibbundler

  23 packages skipped due to time constraints:

- apktool
- citrix_workspace (citrix_workspace_21_03_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- citrix_workspace_21_01_0
- discord
- discord-canary
- ...

  3 packages built successfully:

- libcxx (llvmPackages.libcxx ,llvmPackages_7.libcxx)
- libcxxabi (llvmPackages.libcxxabi ,llvmPackages_7.libcxxabi)
- llvmPackages.libunwind (llvmPackages_7.libunwind)

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/7/libunwind/default.nix:32:3:
```
   |
32 |   cmakeFlags = lib.optionals (!enableShared) [
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/llvm/7/libunwind/default.nix:32:3:
```
   |
32 |   cmakeFlags = lib.optionals (!enableShared) [
   |   ^
```
