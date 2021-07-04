From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: fix missing extra tools
Date: Sun, 04 Jul 2021 14:31:19 +0000
Message-ID: <129231.c873602619@nixpkgs.nixlore.dev>
In-Reply-To: <129231@nixpkgs.nixlore.dev>
References: <129231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129231#issuecomment-873602619
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129231` at f69522b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages skipped due to time constraints:

- bat-extras.prettybat
- ccls
- chromium
- clang-analyzer
- clang-tools
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang ,llvmPackages_latest.clang ,llvmPackages_latest.libstdcxxClang)
- cloudcompare
- include-what-you-use
- lldb (lldb_12 ,llvmPackages_12.lldb ,llvmPackages_latest.lldb)
- llvmPackages_12.clang-manpages (llvmPackages_latest.clang-manpages)
- ...

  1 package built successfully:

- llvmPackages_12.libclang (llvmPackages_12.clang-unwrapped ,llvmPackages_latest.clang-unwrapped ,llvmPackages_latest.libclang)

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/12/clang/default.nix:47:7:
```
   |
47 |       ./purity.patch
   |       ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang.' doesn't match anything in file '/nix/store/y3zgrcm308i851an6adrxjjplrvl72dk-clang-12.0.0/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang-cpp.' doesn't match anything in file '/nix/store/y3zgrcm308i851an6adrxjjplrvl72dk-clang-12.0.0/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
--------

Result of `nixpkgs-review pr 129231` at f69522b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages skipped due to time constraints:

- bat-extras.prettybat
- ccls
- chromium
- clang-analyzer
- clang-tools
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang ,llvmPackages_latest.clang ,llvmPackages_latest.libstdcxxClang)
- clipbuzz
- cloudcompare
- google-cloud-cpp
- include-what-you-use
- ...

  1 package built successfully:

- llvmPackages_12.libclang (llvmPackages_12.clang-unwrapped ,llvmPackages_latest.clang-unwrapped ,llvmPackages_latest.libclang)

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/12/clang/default.nix:47:7:
```
   |
47 |       ./purity.patch
   |       ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang-cpp.' doesn't match anything in file '/nix/store/w8lcay10gwfdjnq601j3jbhifhrdy23k-clang-12.0.0/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang.' doesn't match anything in file '/nix/store/w8lcay10gwfdjnq601j3jbhifhrdy23k-clang-12.0.0/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
