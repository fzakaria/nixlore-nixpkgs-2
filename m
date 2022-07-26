From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Tue, 26 Jul 2022 21:10:52 +0000
Message-ID: <182840.c1195985241@nixpkgs.nixlore.dev>
In-Reply-To: <182840@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#issuecomment-1195985241
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> clang fails with:
> 
> ```
> error: builder for '/nix/store/0zs2ywxp0sx135skdq85pa5cyysnpy27-clang-unstable-2022-25-07.drv' failed with exit code 1;
>        last 10 log lines:
>        > -- Performing Test CXX_SUPPORTS_NO_NESTED_ANON_TYPES_FLAG - Failed
>        > CMake Error at /nix/store/injxx5x98lwqxjy06s2a36xc6kgklrmr-llvm-unstable-2022-25-07-dev/lib/cmake/llvm/TableGen.cmake:10 (message):
>        >   LLVM_TABLEGEN_EXE not set
>        > Call Stack (most recent call first):
>        >   include/clang/Driver/CMakeLists.txt:2 (tablegen)
>        >
>        > 
>        > -- Configuring incomplete, errors occurred!
>        > See also "/build/clang-src-unstable-2022-25-07/clang/build/CMakeFiles/CMakeOutput.log".
>        > See also "/build/clang-src-unstable-2022-25-07/clang/build/CMakeFiles/CMakeError.log".
>        For full logs, run 'nix log /nix/store/0zs2ywxp0sx135skdq85pa5cyysnpy27-clang-unstable-2022-25-07.drv'.
> error: 1 dependencies of derivation '/nix/store/xv921slzis4k53mq3ng99hg6x98w6vjp-clang-tools-unstable-2022-25-07.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/r7wxw81ghq0rbcggrbv854p3q3jvrnpn-mesa-22.1.3.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/8p1ps842isbaapkklsqdj2a81fxhhb87-ghc-shell-for-ghc-buildenv-9.3-0-env.drv' failed to build
> ```

now passes since b3d7f20, great work @Ericson2314!
