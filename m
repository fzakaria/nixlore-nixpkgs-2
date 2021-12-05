From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: 0.5 -> 0.6.1
Date: Sun, 05 Dec 2021 22:10:53 +0000
Message-ID: <144394.c986309613@nixpkgs.nixlore.dev>
In-Reply-To: <144394@nixpkgs.nixlore.dev>
References: <144394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144394#issuecomment-986309613
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on macos 10.15 with

```
[ 47%] Built target jxl_enc-obj
[ 47%] Built target jxl_dec-obj
[ 47%] Linking CXX shared library ../libjxl.dylib
[ 47%] Linking CXX shared library ../libjxl_dec.dylib
[ 48%] Linking CXX static library libjxl_dec.a
[ 50%] Linking CXX static library libjxl.a
ld: unknown option: --exclude-libs=ALL
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/CMakeFiles/jxl.dir/build.make:320: libjxl.0.6.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:3870: lib/CMakeFiles/jxl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
ld: unknown option: --exclude-libs=ALL
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/CMakeFiles/jxl_dec.dir/build.make:213: libjxl_dec.0.6.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:3013: lib/CMakeFiles/jxl_dec.dir/all] Error 2
[ 50%] Built target jxl_dec-static
[ 50%] Built target jxl-static
make: *** [Makefile:146: all] Error 2
builder for '/nix/store/785zvb41g7rb9kf6jy7qg9s3cjpmkn35-libjxl-0.6.1.drv' failed with exit code 2
error: build of '/nix/store/785zvb41g7rb9kf6jy7qg9s3cjpmkn35-libjxl-0.6.1.drv' failed
```
