From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 04:45:14 +0000
Message-ID: <98598.rc495528076@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495524946@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495524946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495528076
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/make-safe-for-sandbox.patch b/pkgs/development/compilers/ponyc/make-safe-for-sandbox.patch
> @@ -0,0 +1,93 @@
> [...]
> +-    URL https://github.com/google/benchmark/archive/v1.5.0.tar.gz
> ++    SOURCE_DIR gbenchmark-prefix/src/benchmark
> +     CMAKE_ARGS -DCMAKE_BUILD_TYPE=${PONYC_LIBS_BUILD_TYPE} -DCMAKE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX} -DBENCHMARK_ENABLE_GTEST_TESTS=OFF -DCMAKE_CXX_FLAGS=-fpic --no-warn-unused-cli
> + )
> + 
> + ExternalProject_Add(googletest
> +-    URL https://github.com/google/googletest/archive/release-1.8.1.tar.gz
> ++    URL /nix/store/pasaddah8gabrvws74lvr9szc4l82hw9-release-1.8.1.tar.gz

Done!
