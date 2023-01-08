From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sun, 08 Jan 2023 17:15:36 +0000
Message-ID: <209536.c1374884314@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1374884314
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for those who want to see if it builds for your platform:

```
nix build .#llvmPackages_15.bintools .#llvmPackages_15.bintools-unwrapped .#llvmPackages_15.bintoolsNoLibc .#llvmPackages_15.clang .#llvmPackages_15.clang-manpages .#llvmPackages_15.clang-unwrapped .#llvmPackages_15.clangNoCompilerRt .#llvmPackages_15.clangNoCompilerRtWithLibc .#llvmPackages_15.clangNoLibc .#llvmPackages_15.clangNoLibcxx .#llvmPackages_15.clangUseLLVM .#llvmPackages_15.compiler-rt .#llvmPackages_15.compiler-rt-libc .#llvmPackages_15.compiler-rt-no-libc .#llvmPackages_15.libclang .#llvmPackages_15.libcxx .#llvmPackages_15.libcxxClang .#llvmPackages_15.libcxxStdenv .#llvmPackages_15.libcxxabi .#llvmPackages_15.libllvm .#llvmPackages_15.libstdcxxClang .#llvmPackages_15.libunwind .#llvmPackages_15.lld .#llvmPackages_15.llvm .#llvmPackages_15.llvm-manpages .#llvmPackages_15.openmp .#llvmPackages_15.stdenv
```

`.#llvmPackages_15.lldb` (not in the list upper) doesn't build on x86_64-darwin yet.
