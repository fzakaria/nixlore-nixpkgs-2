From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sat, 28 Jan 2023 06:42:15 +0000
Message-ID: <194634.c1407310826@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1407310826
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[wegank said](https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1407294740):

> I think I'll merge it if Zig builds on my (slow) aarch64-linux machine.

I built the following packages on my Linux AArch64 machine. They all built successfully at commit d231d18e4aa5e1d00f86b4f484f9e4344538e3ea + my two Zig patches (#210324):

```
30 packages built:
cargo-lambda
cargo-zigbuild
clang-tools_15
clang_15
clipbuzz
lld_15
lldb_15
llvmPackages_15.bintools
llvmPackages_15.bintools-unwrapped
llvmPackages_15.bintoolsNoLibc
llvmPackages_15.clang-manpages
llvmPackages_15.libclang
llvmPackages_15.clangNoCompilerRt
llvmPackages_15.clangNoCompilerRtWithLibc
llvmPackages_15.clangNoLibc
llvmPackages_15.clangNoLibcxx
llvmPackages_15.clangUseLLVM
llvmPackages_15.compiler-rt
llvmPackages_15.libcxx
llvmPackages_15.libcxxClang
llvmPackages_15.libcxxStdenv
llvmPackages_15.libcxxabi
llvmPackages_15.llvm
llvmPackages_15.libunwind
llvmPackages_15.lldb-manpages
llvmPackages_15.llvm-manpages
llvmPackages_15.openmp
llvmPackages_15.stdenv
zig
zig_0_9
```

> Linux ubuntu-linux-22-04-desktop 5.15.0-41-generic #44-Ubuntu SMP Thu Jun 23 11:20:13 UTC 2022 aarch64 GNU/Linux
