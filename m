From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12: 12.0.0-rc5 -> 12.0.0
Date: Thu, 15 Apr 2021 14:54:49 +0000
Message-ID: <119541.c820494635@nixpkgs.nixlore.dev>
In-Reply-To: <119541@nixpkgs.nixlore.dev>
References: <119541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119541#issuecomment-820494635
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119541` at 2c2e8662 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages skipped due to time constraints:

- chromium
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang)
- lld_12 (llvmPackages_12.lld)
- lldb_12 (llvmPackages_12.lldb)
- llvmPackages_12.bintools
- llvmPackages_12.clang-manpages
- llvmPackages_12.clang-unwrapped
- llvmPackages_12.compiler-rt
- llvmPackages_12.libclang
- llvmPackages_12.libcxxClang
- ...

  3 packages built successfully:

- llvmPackages_12.libcxx
- llvmPackages_12.libcxxabi
- llvmPackages_12.libunwind

  18 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/llvm/12/libunwind/default.nix:20:3:
```
   |
20 |   cmakeFlags = lib.optional (!enableShared) "-DLIBUNWIND_ENABLE_SHARED=OFF";
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/lldb/default.nix:75:3:
```
   |
75 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/llvm/12/clang/default.nix:98:5:
```
   |
98 |     installPhase = ''
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/llvm/12/clang/default.nix:39:7:
```
   |
39 |       ./purity.patch
   |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/compiler-rt/default.nix:19:3:
```
   |
19 |   NIX_CFLAGS_COMPILE = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/libunwind/default.nix:20:3:
```
   |
20 |   cmakeFlags = lib.optional (!enableShared) "-DLIBUNWIND_ENABLE_SHARED=OFF";
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/lld/default.nix:33:3:
```
   |
33 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/llvm/12/compiler-rt/default.nix:52:5:
```
   |
52 |     ./compiler-rt-codesign.patch # Revert compiler-rt commit that makes codesign mandatory
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/llvm/12/libc++/default.nix:1:23:
```
  |
1 | { lib, stdenv, fetch, fetchpatch, cmake, python3, libcxxabi, llvm, fixDarwinDylibNames, version
  |                       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/libc++/default.nix:43:3:
```
   |
43 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/llvm/12/libc++abi/default.nix:37:3:
```
   |
37 |   installPhase = if stdenv.isDarwin
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/clang/default.nix:85:5:
```
   |
85 |     meta = {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/llvm/12/lldb/default.nix:30:15:
```
   |
30 |   patches = [ ./lldb-procfs.patch ];
   |               ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/llvm/12/compiler-rt/default.nix:19:3:
```
   |
19 |   NIX_CFLAGS_COMPILE = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/openmp.nix:19:3:
```
   |
19 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/llvm/12/clang/default.nix:94:5:
```
   |
94 |     buildPhase = ''
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/llvm/12/clang/default.nix:108:5:
```
    |
108 |     meta.description = "man page for Clang ${version}";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/llvm/12/clang/default.nix:108:5:
```
    |
108 |     meta.description = "man page for Clang ${version}";
    |     ^
```
--------

Result of `nixpkgs-review pr 119541` at 2c2e8662 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages skipped due to time constraints:

- chromium
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang)
- lld_12 (llvmPackages_12.lld)
- lldb_12 (llvmPackages_12.lldb)
- llvmPackages_12.clang-unwrapped
- llvmPackages_12.libclang
- llvmPackages_12.libcxxClang
- llvmPackages_12.libcxxStdenv
- llvmPackages_12.lldClang
- llvmPackages_12.lldClangNoCompilerRt
- ...

  2 packages built successfully:

- llvmPackages_12.libcxx
- llvmPackages_12.libcxxabi

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/llvm/12/clang/default.nix:39:7:
```
   |
39 |       ./purity.patch
   |       ^
```
