From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Thu, 28 Oct 2021 20:40:25 +0000
Message-ID: <137707.c954193823@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-954193823
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that the build now wants openssl:
> 
> ```
> CMake Error at /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
>   Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the
>   system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY
>   OPENSSL_INCLUDE_DIR)
> Call Stack (most recent call first):
>   /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
>   /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/share/cmake-3.21/Modules/FindOpenSSL.cmake:574 (find_package_handle_standard_args)
>   /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/share/cmake-3.21/Modules/CMakeFindDependencyMacro.cmake:47 (find_package)
>   /nix/store/pqw4n75kz23qgi11nims4l0yqvdkjlhg-thrift-0.15.0/lib/cmake/thrift/ThriftConfig.cmake:80 (find_dependency)
>   cmake_modules/ThirdpartyToolchain.cmake:234 (find_package)
>   cmake_modules/ThirdpartyToolchain.cmake:1319 (resolve_dependency)
>   CMakeLists.txt:506 (include)
> ```
> 
> Or more accurately, thrift want's openssl as well.

What attribute did you try to nix-build to get this error?
