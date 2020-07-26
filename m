From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.17.3 -> 3.18.0
Date: Sun, 26 Jul 2020 15:41:31 +0000
Message-ID: <93886.rc460542077@nixpkgs.nixlore.dev>
In-Reply-To: <93886.rc460496878@nixpkgs.nixlore.dev>
References: <93886@nixpkgs.nixlore.dev> <93886.rc460496878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93886#discussion_r460542077
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/search-path.patch b/pkgs/development/tools/build-managers/cmake/search-path.patch
> @@ -39,34 +40,11 @@ diff -ur cmake-3.9.1/Modules/Platform/UnixPaths.cmake cmake-3.9.1-mod/Modules/Pl
> [...]
> --  "${_cmake_sysroot_compile}/usr/include"
> -+  @libc_dev@/include
> -   )
> - set(_CMAKE_CUDA_IMPLICIT_INCLUDE_DIRECTORIES_INIT
> -   ${CMAKE_CUDA_IMPLICIT_INCLUDE_DIRECTORIES}
> --  "${_cmake_sysroot_compile}/usr/include"
> -+  @libc_dev@/include
> -   )

Thank you, this should be fixed now :)
