From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjpeg_turbo fails to build on darwin (blocking staging-next)
Date: Fri, 04 Dec 2020 14:52:13 +0000
Message-ID: <105854.c738826595@nixpkgs.nixlore.dev>
In-Reply-To: <105854@nixpkgs.nixlore.dev>
References: <105854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105854#issuecomment-738826595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with the cmake update reverted yielded another issue 

```
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_x86_64_osx.dir/addvdi3.c.o
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_x86_64_osx.dir/mulodi4.c.o
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_x86_64_osx.dir/addvsi3.c.o
[ 28%] Building C object lib/xray/CMakeFiles/RTXray.osx.dir/xray_trampoline_x86_64.S.o
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_x86_64_osx.dir/mulosi4.c.o
[ 28%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_x86_64_osx.dir/addvti3.c.o
error: invalid argument '-std=c++11' not allowed with 'C'
make[2]: *** [lib/xray/CMakeFiles/RTXray.osx.dir/build.make:95:
lib/xray/CMakeFiles/RTXray.osx.dir/xray_trampoline_x86_64.S.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3416: lib/xray/CMakeFiles/RTXray.osx.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
...
...
[ 61%] Built target clang_rt.cc_kext_x86_64_osx
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/p8mfdfr25fj2zbccxc73qlcjkmvbncjj-compiler-rt-7.1.0.drv' failed with exit code 2
cannot build derivation '/nix/store/54qxgfn9brdcymglwqm0l9rf107g3sp2-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qqy56jvjmy4pmfmxfw0vrqbndbsjg8k8-clang-wrapper-7.1.0.drv': 1 dependencies couldn't be built
building '/nix/store/b230pf371c9gipa56zm8lnjckm59a02i-lld-7.1.0.drv'...
cannot build derivation '/nix/store/gh88mfa2f6xcpw9y9hms4ibnsrylb9hc-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rnmi449bghqwpa2waj5wf0svjb6ry4qa-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fpxpraayg6ynpsq239vnnz55sv7xnxsx-libjpeg-turbo-2.0.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fpxpraayg6ynpsq239vnnz55sv7xnxsx-libjpeg-turbo-2.0.6.drv' failed
```
