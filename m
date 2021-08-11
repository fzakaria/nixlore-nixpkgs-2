From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Wed, 11 Aug 2021 03:40:17 +0000
Message-ID: <133217.c896475079@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-896475079
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133217` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- fast-cli
- pdal
- puppeteer-cli
- python38Packages.tiledb
- python39Packages.tiledb
- zig

  11 packages failed to build:

- emscripten
- lld_13 (llvmPackages_13.lld)
- lldb_13 (llvmPackages_13.lldb)
- llvmPackages_13.clang (llvmPackages_13.libcxxClang)
- llvmPackages_13.clangNoLibc
- llvmPackages_13.clangNoLibcxx
- llvmPackages_13.clangUseLLVM
- llvmPackages_13.compiler-rt (llvmPackages_13.compiler-rt-libc ,llvmPackages_13.compiler-rt-no-libc)
- llvmPackages_13.stdenv (llvmPackages_13.libcxxStdenv)
- llvmPackages_13.libstdcxxClang
- llvmPackages_13.libunwind

  27 packages built:

- bat-extras.prettybat
- binaryen
- ccls
- clang-analyzer
- clang-tools
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libcxxClang ,llvmPackages_latest.clang ,llvmPackages_latest.libcxxClang)
- include-what-you-use
- lldb (lldb_12 ,llvmPackages_12.lldb ,llvmPackages_latest.lldb)
- llvmPackages_12.clang-manpages (llvmPackages_latest.clang-manpages)
- llvmPackages_12.libclang (llvmPackages_12.clang-unwrapped ,llvmPackages_latest.clang-unwrapped ,llvmPackages_latest.libclang)
- llvmPackages_12.clangNoCompilerRt (llvmPackages_latest.clangNoCompilerRt)
- llvmPackages_12.clangNoCompilerRtWithLibc (llvmPackages_latest.clangNoCompilerRtWithLibc)
- llvmPackages_12.clangNoLibc (llvmPackages_latest.clangNoLibc)
- llvmPackages_12.clangNoLibcxx (llvmPackages_latest.clangNoLibcxx)
- llvmPackages_12.clangUseLLVM (llvmPackages_latest.clangUseLLVM)
- llvmPackages_12.stdenv (llvmPackages_12.libcxxStdenv ,llvmPackages_latest.libcxxStdenv ,llvmPackages_latest.stdenv)
- llvmPackages_12.libstdcxxClang (llvmPackages_latest.libstdcxxClang)
- llvmPackages_13.clang-manpages
- llvmPackages_13.libclang (llvmPackages_13.clang-unwrapped)
- llvmPackages_13.clangNoCompilerRt
- llvmPackages_13.clangNoCompilerRtWithLibc
- llvm_13 (llvmPackages_13.llvm)
- llvmPackages_13.llvm-manpages
- llvmPackages_13.openmp
- rust-bindgen
- tiledb
- vscode-extensions.vadimcn.vscode-lldb
