From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.libcxxabi: dedupe `wasm.patch`
Date: Wed, 06 Sep 2023 20:00:45 +0000
Message-ID: <253573.c1709017920@nixpkgs.nixlore.dev>
In-Reply-To: <253573@nixpkgs.nixlore.dev>
References: <253573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253573#issuecomment-1709017920
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253573` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  106 packages built:

- llvmPackages.clang (llvmPackages.libstdcxxClang ,llvmPackages_11.clang ,llvmPackages_11.libstdcxxClang)
- llvmPackages.clangNoLibc (llvmPackages_11.clangNoLibc)
- llvmPackages.clangNoLibcxx (llvmPackages_11.clangNoLibcxx)
- llvmPackages.clangUseLLVM (llvmPackages_11.clangUseLLVM)
- llvmPackages.compiler-rt (llvmPackages.compiler-rt-libc ,llvmPackages.compiler-rt-no-libc ,llvmPackages_11.compiler-rt ,llvmPackages_11.compiler-rt-libc ,llvmPackages_11.compiler-rt-no-libc)
- llvmPackages.compiler-rt.dev (llvmPackages.compiler-rt-libc.dev ,llvmPackages_11.compiler-rt-libc.dev ,llvmPackages_11.compiler-rt-no-libc.dev ,llvmPackages_11.compiler-rt.dev)
- llvmPackages.libcxxClang (llvmPackages_11.libcxxClang)
- llvmPackages.libcxxStdenv (llvmPackages_11.libcxxStdenv)
- llvmPackages.stdenv (llvmPackages_11.stdenv)
- llvmPackages_10.clang (llvmPackages_10.libstdcxxClang)
- llvmPackages_10.clangNoLibc
- llvmPackages_10.clangNoLibcxx
- llvmPackages_10.clangUseLLVM
- llvmPackages_10.compiler-rt (llvmPackages_10.compiler-rt-libc ,llvmPackages_10.compiler-rt-no-libc)
- llvmPackages_10.compiler-rt.dev (llvmPackages_10.compiler-rt-libc.dev)
- llvmPackages_10.libcxxClang
- llvmPackages_10.libcxxStdenv
- llvmPackages_10.stdenv
- llvmPackages_12.clang (llvmPackages_12.libstdcxxClang)
- llvmPackages_12.clangNoLibc
- llvmPackages_12.clangNoLibcxx
- llvmPackages_12.clangUseLLVM
- llvmPackages_12.compiler-rt (llvmPackages_12.compiler-rt-libc ,llvmPackages_12.compiler-rt-no-libc)
- llvmPackages_12.compiler-rt.dev (llvmPackages_12.compiler-rt-libc.dev)
- llvmPackages_12.libcxxClang
- llvmPackages_12.libcxxStdenv
- llvmPackages_12.stdenv
- llvmPackages_5.clang (llvmPackages_5.libstdcxxClang)
- llvmPackages_5.clang-manpages
- llvmPackages_5.libclang (llvmPackages_5.clang-unwrapped)
- llvmPackages_5.libclang.dev (llvmPackages_5.clang-unwrapped.dev)
- llvmPackages_5.libclang.lib (llvmPackages_5.clang-unwrapped.lib)
- llvmPackages_5.libclang.python (llvmPackages_5.clang-unwrapped.python)
- llvmPackages_5.libcxxClang
- llvmPackages_5.libcxxStdenv
- llvmPackages_5.lldb
- llvmPackages_5.lldb.dev
- llvmPackages_5.lldb.lib
- llvmPackages_5.stdenv
- llvmPackages_6.clang (llvmPackages_6.libstdcxxClang)
- llvmPackages_6.clang-manpages
- llvmPackages_6.libclang (llvmPackages_6.clang-unwrapped)
- llvmPackages_6.libclang.dev (llvmPackages_6.clang-unwrapped.dev)
- llvmPackages_6.libclang.lib (llvmPackages_6.clang-unwrapped.lib)
- llvmPackages_6.libclang.python (llvmPackages_6.clang-unwrapped.python)
- llvmPackages_6.libcxxClang
- llvmPackages_6.libcxxStdenv
- llvmPackages_6.lldb
- llvmPackages_6.lldb.dev
- llvmPackages_6.lldb.lib
- llvmPackages_6.stdenv
- llvmPackages_7.clang (llvmPackages_7.libstdcxxClang)
- llvmPackages_7.clang-manpages
- llvmPackages_7.clang-polly-unwrapped
- llvmPackages_7.clang-polly-unwrapped.dev
- llvmPackages_7.clang-polly-unwrapped.lib
- llvmPackages_7.clang-polly-unwrapped.python
- llvmPackages_7.libclang (llvmPackages_7.clang-unwrapped)
- llvmPackages_7.libclang.dev (llvmPackages_7.clang-unwrapped.dev)
- llvmPackages_7.libclang.lib (llvmPackages_7.clang-unwrapped.lib)
- llvmPackages_7.libclang.python (llvmPackages_7.clang-unwrapped.python)
- llvmPackages_7.clangNoCompilerRt
- llvmPackages_7.clangNoCompilerRtWithLibc
- llvmPackages_7.clangNoLibc
- llvmPackages_7.clangNoLibcxx
- llvmPackages_7.clangUseLLVM
- llvmPackages_7.compiler-rt (llvmPackages_7.compiler-rt-libc ,llvmPackages_7.compiler-rt-no-libc)
- llvmPackages_7.compiler-rt.dev (llvmPackages_7.compiler-rt-libc.dev)
- llvmPackages_7.libcxxClang
- llvmPackages_7.libcxxStdenv
- llvmPackages_7.lldb
- llvmPackages_7.lldb.dev
- llvmPackages_7.lldb.lib
- llvmPackages_7.stdenv
- llvmPackages_8.clang (llvmPackages_8.libstdcxxClang)
- llvmPackages_8.clang-manpages
- llvmPackages_8.clang-polly-unwrapped
- llvmPackages_8.clang-polly-unwrapped.dev
- llvmPackages_8.clang-polly-unwrapped.lib
- llvmPackages_8.clang-polly-unwrapped.python
- llvmPackages_8.libclang (llvmPackages_8.clang-unwrapped)
- llvmPackages_8.libclang.dev (llvmPackages_8.clang-unwrapped.dev)
- llvmPackages_8.libclang.lib (llvmPackages_8.clang-unwrapped.lib)
- llvmPackages_8.libclang.python (llvmPackages_8.clang-unwrapped.python)
- llvmPackages_8.clangNoCompilerRt
- llvmPackages_8.clangNoCompilerRtWithLibc
- llvmPackages_8.clangNoLibc
- llvmPackages_8.clangNoLibcxx
- llvmPackages_8.clangUseLLVM
- llvmPackages_8.compiler-rt (llvmPackages_8.compiler-rt-libc ,llvmPackages_8.compiler-rt-no-libc)
- llvmPackages_8.compiler-rt.dev (llvmPackages_8.compiler-rt-libc.dev)
- llvmPackages_8.libcxxClang
- llvmPackages_8.libcxxStdenv
- llvmPackages_8.lldb
- llvmPackages_8.lldb.dev
- llvmPackages_8.lldb.lib
- llvmPackages_8.stdenv
- llvmPackages_9.clang (llvmPackages_9.libstdcxxClang)
- llvmPackages_9.clangNoLibc
- llvmPackages_9.clangNoLibcxx
- llvmPackages_9.clangUseLLVM
- llvmPackages_9.compiler-rt (llvmPackages_9.compiler-rt-libc ,llvmPackages_9.compiler-rt-no-libc)
- llvmPackages_9.compiler-rt.dev (llvmPackages_9.compiler-rt-libc.dev)
- llvmPackages_9.libcxxClang
- llvmPackages_9.libcxxStdenv
- llvmPackages_9.stdenv
