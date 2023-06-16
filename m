From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.24 -> 3.1.41, llvmPackages_16: 16.0.1 -> 16.0.6, binaryen: 112 -> 113
Date: Fri, 16 Jun 2023 00:10:39 +0000
Message-ID: <235624.c1593871179@nixpkgs.nixlore.dev>
In-Reply-To: <235624@nixpkgs.nixlore.dev>
References: <235624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235624#issuecomment-1593871179
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235624` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- fast-cli
- faust2alqt
- faust2alsa
- faust2jack
- faust2jaqt
- faust2sc
- open-music-kontrollers.mephisto
- puppeteer-cli
- sharedown
- sitespeed-io
- tinygo

  1 package failed to build:

- nixd

  47 packages built:

- binaryen
- clang-tools_16
- clang_16 (llvmPackages_16.clang ,llvmPackages_16.libcxxClang)
- clipboard-jh
- emscripten
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- lld_16 (llvmPackages_16.lld)
- lld_16.dev (llvmPackages_16.lld.dev)
- lld_16.lib (llvmPackages_16.lld.lib)
- lldb_16 (llvmPackages_16.lldb)
- lldb_16.dev (llvmPackages_16.lldb.dev)
- lldb_16.lib (llvmPackages_16.lldb.lib)
- llvmPackages_16.clang-manpages
- llvmPackages_16.libclang (llvmPackages_16.clang-unwrapped)
- llvmPackages_16.libclang.dev (llvmPackages_16.clang-unwrapped.dev)
- llvmPackages_16.libclang.lib (llvmPackages_16.clang-unwrapped.lib)
- llvmPackages_16.libclang.python (llvmPackages_16.clang-unwrapped.python)
- llvmPackages_16.clangNoCompilerRt
- llvmPackages_16.clangNoCompilerRtWithLibc
- llvmPackages_16.clangNoLibc
- llvmPackages_16.clangNoLibcxx
- llvmPackages_16.clangUseLLVM
- llvmPackages_16.compiler-rt (llvmPackages_16.compiler-rt-libc ,llvmPackages_16.compiler-rt-no-libc)
- llvmPackages_16.compiler-rt.dev (llvmPackages_16.compiler-rt-libc.dev)
- llvmPackages_16.libcxx
- llvmPackages_16.libcxx.dev
- llvmPackages_16.stdenv (llvmPackages_16.libcxxStdenv)
- llvmPackages_16.libcxxabi
- llvmPackages_16.libcxxabi.dev
- llvm_16 (llvmPackages_16.llvm)
- llvm_16.dev (llvmPackages_16.llvm.dev)
- llvm_16.lib (llvmPackages_16.llvm.lib)
- llvm_16.python (llvmPackages_16.llvm.python)
- llvmPackages_16.libstdcxxClang
- llvmPackages_16.libunwind
- llvmPackages_16.libunwind.dev
- llvmPackages_16.lldb-manpages
- llvmPackages_16.llvm-manpages
- llvmPackages_16.openmp
- llvmPackages_16.openmp.dev
- vlang
- vtm
