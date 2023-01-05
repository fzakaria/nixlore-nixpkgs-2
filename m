From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Thu, 05 Jan 2023 02:18:42 +0000
Message-ID: <184041.c1371680576@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1371680576
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the build logs from nixpkgs-review.

nixpkgs-review logs
```
From https://github.com/NixOS/nixpkgs
   71d8cfd91d6..40f70550185  master     -> refs/nixpkgs-review/0
Preparing worktree (detached HEAD 40f70550185)
Updating files:  32% (10647/33104)
Updating files:  33% (10925/33104)
Updating files:  34% (11256/33104)
Updating files:  35% (11587/33104)
Updating files:  36% (11918/33104)
Updating files:  37% (12249/33104)
Updating files:  38% (12580/33104)
Updating files:  39% (12911/33104)
Updating files:  40% (13242/33104)
Updating files:  41% (13573/33104)
Updating files:  42% (13904/33104)
Updating files:  43% (14235/33104)
Updating files:  44% (14566/33104)
Updating files:  45% (14897/33104)
Updating files:  46% (15228/33104)
Updating files:  47% (15559/33104)
Updating files:  48% (15890/33104)
Updating files:  49% (16221/33104)
Updating files:  50% (16552/33104)
Updating files:  51% (16884/33104)
Updating files:  52% (17215/33104)
Updating files:  53% (17546/33104)
Updating files:  54% (17877/33104)
Updating files:  55% (18208/33104)
Updating files:  56% (18539/33104)
Updating files:  57% (18870/33104)
Updating files:  58% (19201/33104)
Updating files:  59% (19532/33104)
Updating files:  60% (19863/33104)
Updating files:  61% (20194/33104)
Updating files:  62% (20525/33104)
Updating files:  63% (20856/33104)
Updating files:  63% (20877/33104)
Updating files:  64% (21187/33104)
Updating files:  65% (21518/33104)
Updating files:  66% (21849/33104)
Updating files:  67% (22180/33104)
Updating files:  68% (22511/33104)
Updating files:  69% (22842/33104)
Updating files:  70% (23173/33104)
Updating files:  71% (23504/33104)
Updating files:  72% (23835/33104)
Updating files:  73% (24166/33104)
Updating files:  74% (24497/33104)
Updating files:  75% (24828/33104)
Updating files:  76% (25160/33104)
Updating files:  77% (25491/33104)
Updating files:  78% (25822/33104)
Updating files:  79% (26153/33104)
Updating files:  80% (26484/33104)
Updating files:  81% (26815/33104)
Updating files:  82% (27146/33104)
Updating files:  83% (27477/33104)
Updating files:  84% (27808/33104)
Updating files:  85% (28139/33104)
Updating files:  86% (28470/33104)
Updating files:  87% (28801/33104)
Updating files:  88% (29132/33104)
Updating files:  89% (29463/33104)
Updating files:  90% (29794/33104)
Updating files:  91% (30125/33104)
Updating files:  92% (30456/33104)
Updating files:  92% (30535/33104)
Updating files:  93% (30787/33104)
Updating files:  94% (31118/33104)
Updating files:  95% (31449/33104)
Updating files:  96% (31780/33104)
Updating files:  97% (32111/33104)
Updating files:  98% (32442/33104)
Updating files:  99% (32773/33104)
Updating files: 100% (33104/33104)
Updating files: 100% (33104/33104), done.
HEAD is now at 40f70550185 Merge pull request #209092 from qowoz/gdu
Automatic merge went well; stopped before committing as requested
these 27 derivations will be built:
  /nix/store/5b38vlx43qwarxbyrwnhbv3y991bm4g0-regex-rure-0.1.2.0.drv
  /nix/store/5ldd0x6n1qvba5y9fdyszv1adv1pcpgm-jacinda-1.2.0.0.drv
  /nix/store/65396b182w528nbmc2cplv5kvd60i5pq-nix-serve-ng-1.0.0.drv
  /nix/store/vjvnc6z6ip37cn2c3bvd2bnwd23npxkg-avr-stage-static-gcc-11.3.0.drv
  /nix/store/nawdcxspvxafkm6d86aw5qmwfmaajbhy-avr-stage-static-gcc-wrapper-11.3.0.drv
  /nix/store/6lcq9bhrldgm9y9m325x2rqkb2wrsg2q-stdenv-darwin.drv
  /nix/store/8m09fb8dwbcdq036jsnpjm36ci6y4vpw-echidna-2.0.4.drv
  /nix/store/rdq5zx8g9y7nlb1pmizr6cmzjkz25lbx-fishplugin-fishtape-3.0.1.drv
  /nix/store/ap12v7vc1cj4d08f339a3wqz303hk2zb-fish.drv
  /nix/store/ch1l2p62lgvgwdyfjygy4dwn3840n32x-avr-libc-avr-2.1.0.drv
  /nix/store/kh785ydapaf60vcyxn2zch73c4jcdp93-avr-binutils-wrapper-2.39.drv
  /nix/store/lar32mpmk49j22ka84c0wmspd7agiaw0-avr-stage-final-gcc-11.3.0.drv
  /nix/store/aqchk8gmpc1m7djd9k4dsncr2pn3h2bz-avr-stage-final-gcc-wrapper-11.3.0.drv
  /nix/store/c5hjx051h4yynqipgnjqq5040r4pw2vl-gitit-0.15.1.0.drv
  /nix/store/mkyj127cnkdi6g94av4y43yx9bfjw8f3-Agda-2.6.2.2.drv
  /nix/store/dn2g0z4brak40r8li22f7l95m3x0mkkq-emacs-agda-mode-2.6.2.2.drv
  /nix/store/fa95b1nc90njffgryy3yyi2qf8y91lwj-spacecookie-1.0.0.2.drv
  /nix/store/sn2cckdp48c70bbfbx0g85r31qac808l-isabelle-2022.drv
  /nix/store/fcqcs8ffq3yl69z08d3mfa66vjs301nq-isabelle-linter-unstable-2022-09-05.drv
  /nix/store/iaj5b09jgmk8q5ymg2h84b30rikxymzj-TrenchBroom-2022.1.drv
  /nix/store/ycfdzfgr2cjmp76cm2spni2lgxmc4g3b-hledger-check-fancyassertions.drv
  /nix/store/miv349p5ybgkn48h52m8n7lzjmlr1zvp-hledger-check-fancyassertions-1.27.1.drv
  /nix/store/q8mfxjigazn994ywpw7a62akjggmdyc6-klipper-genconf.drv
  /nix/store/zrqx76myf1j9czvwrnvz7qf2z8nb1j5z-agdaWithPackages-2.6.2.2.drv
  /nix/store/zs6axfdjsd3vc5dx6il2rr698z1vimyi-fishplugin-fzf.fish-9.2.drv
  /nix/store/s5sjjaqnfc376py7559dlyn4n24lxviv-env.drv
  /nix/store/kwr570dwjs9i1ammbigqasj9xzqb0vqm-review-shell.drv
building '/nix/store/iaj5b09jgmk8q5ymg2h84b30rikxymzj-TrenchBroom-2022.1.drv'...
building '/nix/store/8m09fb8dwbcdq036jsnpjm36ci6y4vpw-echidna-2.0.4.drv'...
building '/nix/store/rdq5zx8g9y7nlb1pmizr6cmzjkz25lbx-fishplugin-fishtape-3.0.1.drv'...
building '/nix/store/c5hjx051h4yynqipgnjqq5040r4pw2vl-gitit-0.15.1.0.drv'...
error: builder for '/nix/store/rdq5zx8g9y7nlb1pmizr6cmzjkz25lbx-fishplugin-fishtape-3.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >   ---
       >     operator: =
       >     expected: '# fail 1'
       >     actual: ''
       >     at: /private/tmp/nix-build-fishplugin-fishtape-3.0.1.drv-0/source/tests/tap.fish:19
       >   ...
       >
       > 1..31
       > # pass 21
       > # fail 10
       For full logs, run 'nix log /nix/store/rdq5zx8g9y7nlb1pmizr6cmzjkz25lbx-fishplugin-fishtape-3.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/ap12v7vc1cj4d08f339a3wqz303hk2zb-fish.drv' failed to build
building '/nix/store/mkyj127cnkdi6g94av4y43yx9bfjw8f3-Agda-2.6.2.2.drv'...
error: 1 dependencies of derivation '/nix/store/zs6axfdjsd3vc5dx6il2rr698z1vimyi-fishplugin-fzf.fish-9.2.drv' failed to build
error: builder for '/nix/store/8m09fb8dwbcdq036jsnpjm36ci6y4vpw-echidna-2.0.4.drv' failed with exit code 1;
       last 10 log lines:
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > generated echidna.cabal
       > configureFlags: --verbose --prefix=/nix/store/cml1lmmdl3rwh98zagx3670jrsq1581g-echidna-2.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --with-gcc=clang --package-db=/private/tmp/nix-build-echidna-2.0.4.drv-0/tmp.KzlSgSu9YL/package.conf.d --ghc-options=-j2 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --extra-lib-dirs=/nix/store/nm5f2lmgn13058mim1m6n7gk7q6cxm8j-ncurses-6.3-p20220507/lib --extra-lib-dirs=/nix/store/vw2n3nhn0bi9f4p1hb6dbjjzb3j9bmf5-libffi-3.4.4/lib --extra-lib-dirs=/nix/store/kdpzqz0xnmqixkc0xkach6dryk5rxqc3-gmp-with-cxx-6.2.1/lib --extra-include-dirs=/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include --extra-lib-dirs=/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/lib --extra-include-dirs=/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include --extra-lib-dirs=/nix/store/xswkgwgkj4gg37jda8d1glsz49qrdcr9-libcxx-11.1.0/lib --extra-include-dirs=/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include --extra-lib-dirs=/nix/store/2123rhphsczd9kkp5bcv9z8npmxb9ccn-libcxxabi-11.1.0/lib --extra-lib-dirs=/nix/store/1j4jjn0y9jm186qbb95h9a3xj4l6l45j-compiler-rt-libc-11.1.0/lib --extra-framework-dirs=/nix/store/g8b81w9kpb82gm7702ca692mp5flm7pf-apple-framework-CoreFoundation-11.0.0/Library/Frameworks --extra-include-dirs=/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include --extra-lib-dirs=/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/lib
       > Using Parsec parser
       > Configuring echidna-2.0.4...
       >
       > Setup: Encountered missing or private dependencies:
       > sbv
       >
       For full logs, run 'nix log /nix/store/8m09fb8dwbcdq036jsnpjm36ci6y4vpw-echidna-2.0.4.drv'.
building '/nix/store/vjvnc6z6ip37cn2c3bvd2bnwd23npxkg-avr-stage-static-gcc-11.3.0.drv'...
error: builder for '/nix/store/iaj5b09jgmk8q5ymg2h84b30rikxymzj-TrenchBroom-2022.1.drv' failed with exit code 1;
       last 10 log lines:
       > CMake Error at /nix/store/4lqag9hdrzfcpsrb79ny90jlwnn5gckz-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
       >   Could NOT find freetype (missing: freetype_LIBRARY freetype_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/4lqag9hdrzfcpsrb79ny90jlwnn5gckz-cmake-3.24.3/share/cmake-3.24/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
       >   cmake/packages/freetype-config.cmake:29 (find_package_handle_standard_args)
       >   CMakeLists.txt:118 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > See also "/tmp/nix-build-TrenchBroom-2022.1.drv-0/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/iaj5b09jgmk8q5ymg2h84b30rikxymzj-TrenchBroom-2022.1.drv'.
building '/nix/store/ycfdzfgr2cjmp76cm2spni2lgxmc4g3b-hledger-check-fancyassertions.drv'...
error: builder for '/nix/store/ycfdzfgr2cjmp76cm2spni2lgxmc4g3b-hledger-check-fancyassertions.drv' failed with exit code 1;
       last 6 log lines:
       > [1 of 1] Compiling Main             ( tmp.hs, tmp.o )
       > Linking tmp ...
       > libc++abi: terminating with uncaught exception of type std::runtime_error: Failed to spawn codesign_allocate: No such file or directory
       > /nix/store/xr3ajrx1wqy12bapwmmp4djk4cczka1s-post-link-sign-hook: line 4: 12698 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/8w17sv1ibalci18ysz93zyd4k536vbhl-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
       > clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
       > `cc' failed in phase `Linker'. (Exit code: 134)
       For full logs, run 'nix log /nix/store/ycfdzfgr2cjmp76cm2spni2lgxmc4g3b-hledger-check-fancyassertions.drv'.
error: 1 dependencies of derivation '/nix/store/miv349p5ybgkn48h52m8n7lzjmlr1zvp-hledger-check-fancyassertions-1.27.1.drv' failed to build
building '/nix/store/sn2cckdp48c70bbfbx0g85r31qac808l-isabelle-2022.drv'...
error: builder for '/nix/store/sn2cckdp48c70bbfbx0g85r31qac808l-isabelle-2022.drv' failed with exit code 2;
       last 10 log lines:
       > Updating Autotools / GNU config script to a newer upstream version: ./contrib/polyml-test-bafe319bc3a6-1/src/config.guess
       > configuring
       > fixing libtool script ./contrib/polyml-test-bafe319bc3a6-1/src/ltmain.sh
       > ./contrib/polyml-test-bafe319bc3a6-1/src/configure
       > no configure script, doing nothing
       > building
       > Building isabelle setup
       > Building HOL heap
       > /private/tmp/nix-build-isabelle-2022.drv-0/Isabelle2022/lib/scripts/isabelle-platform: line 26: sw_vers: command not found
       > *** I/O error: /tmp/isabelle-/bash_timing1831743166661706493
       For full logs, run 'nix log /nix/store/sn2cckdp48c70bbfbx0g85r31qac808l-isabelle-2022.drv'.
error: 1 dependencies of derivation '/nix/store/fcqcs8ffq3yl69z08d3mfa66vjs301nq-isabelle-linter-unstable-2022-09-05.drv' failed to build
building '/nix/store/65396b182w528nbmc2cplv5kvd60i5pq-nix-serve-ng-1.0.0.drv'...
error: output '/nix/store/mz2md4i7w9b29ixxv704mvs3vh3729zp-gitit-0.15.1.0' is not allowed to refer to the following paths:
         /nix/store/qipf3fwrc65wymwfxzifbyx6x8xq7pkd-HTTP-4000.4.1
building '/nix/store/5b38vlx43qwarxbyrwnhbv3y991bm4g0-regex-rure-0.1.2.0.drv'...
error: builder for '/nix/store/65396b182w528nbmc2cplv5kvd60i5pq-nix-serve-ng-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > Using tar found on system at:
       > /nix/store/qzg00x5x31hh6khy493m8iyn5ikirg3r-gnutar-1.34/bin/tar
       > No uhc found
       > building
       > Preprocessing executable 'nix-serve' for nix-serve-ng-1.0.0..
       > compiling dist/build/nix-serve/nix-serve-tmp/Nix_hsc_make.c failed (exit code 1)
       > rsp file was: "dist/build/nix-serve/nix-serve-tmp/hsc2hscall28741-0.rsp"
       > command was: /nix/store/fb4rdxr69sy1vsi98z3njxjzdq3rj3ah-clang-wrapper-11.1.0/bin/clang -c dist/build/nix-serve/nix-serve-tmp/Nix_hsc_make.c -o dist/build/nix-serve/nix-serve-tmp/Nix_hsc_make.o --target=arm64-apple-darwin --target=arm64-apple-darwin --target=arm64-apple-darwin -F/nix/store/g8b81w9kpb82gm7702ca692mp5flm7pf-apple-framework-CoreFoundation-11.0.0/Library/Frameworks -D__GLASGOW_HASKELL__=902 -Ddarwin_BUILD_OS=1 -Daarch64_BUILD_ARCH=1 -Ddarwin_HOST_OS=1 -Daarch64_HOST_ARCH=1 -Icbits -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/zzqhakprjbjyd2jgdpaizmpk7qf5jsmq-boost-1.79.0-dev/include -I/nix/store/cpzwbj239jpk7a2hkrlq45l3h9nsmz54-nix-2.12.0-dev/include -I/nix/store/89lk281qhrdbdgv9dwfbxkp24c6rlb92-boehm-gc-8.2.2-dev/include -I/nix/store/8arlgxa88ywsgc1i3sxfbj7gxpn8g5pz-nlohmann_json-3.11.2/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/cpzwbj239jpk7a2hkrlq45l3h9nsmz54-nix-2.12.0-dev/include/nix -Idist/build/cbits -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/zzqhakprjbjyd2jgdpaizmpk7qf5jsmq-boost-1.79.0-dev/include -I/nix/store/cpzwbj239jpk7a2hkrlq45l3h9nsmz54-nix-2.12.0-dev/include -I/nix/store/89lk281qhrdbdgv9dwfbxkp24c6rlb92-boehm-gc-8.2.2-dev/include -I/nix/store/8arlgxa88ywsgc1i3sxfbj7gxpn8g5pz-nlohmann_json-3.11.2/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/cpzwbj239jpk7a2hkrlq45l3h9nsmz54-nix-2.12.0-dev/include/nix -std=c++17 -Idist/build/nix-serve/autogen -Idist/build/global-autogen -include dist/build/nix-serve/autogen/cabal_macros.h -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/znbipr33nxyy4qq3xzbfgs68v0p7x6iw-zlib-1.2.13-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/process-1.6.13.2/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/rf1i0hici411i0zfinpxpncfrlpc1k0f-network-3.1.2.7/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/network-3.1.2.7-AmVVGD5XBbk5vvu9NIEZsO/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/19rbpykcsfr8cz7m865xjnzkxf26p789-old-time-1.1.0.3/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/old-time-1.1.0.3-HrRPuZ5sKr02rlmYW3099F/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/057k538sssbr55qd4642saf1hfwilfdx-unix-compat-0.5.4/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/unix-compat-0.5.4-2KXB2Pn1sBTCfz9f33y4OD/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/vc734bk9d8n0qq4zrammk8d1cp2ky5wq-vector-0.12.3.1/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/vector-0.12.3.1-KqnLyRTKrS5CEKshEeusyl/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/unix-2.7.2.2/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/time-1.11.1.1/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/4jbfflcpimaw07qxv9dnm93wm74ri7b6-primitive-0.7.3.0/lib/ghc-9.2.4/aarch64-osx-ghc-9.2.4/primitive-0.7.3.0-EquHopcL5wo7pvS1tuHLRS/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/bytestring-0.11.3.1/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/sp0md4cxhd13jipqm2225mim7g5spjdp-libcxx-11.1.0-dev/include -I/nix/store/ia78lgi03y0cpj9y75m0a3fjv25hlblx-libcxxabi-11.1.0-dev/include -I/nix/store/c85j441hrgg8b63k9iq0m6q5gkqpsvmz-libobjc-11.0.0/include -I/nix/store/wx7vf2vzz1dqqp0vl2d3v88bzp2540n2-libiconv-50/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/base-4.16.3.0/include -I/nix/store/2nlgdizz8d35szxwdvcfq1yd3bmn091a-gmp-with-cxx-6.2.1-dev/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/ghc-bignum-1.2/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/include -I/nix/store/kqskf2kik5b9bn0czkvj8miwkn8rh2yc-libffi-3.4.4-dev/include -I/nix/store/ax9zk1cd0mqyadyad3njmp3by98aisyz-ghc-9.2.4/lib/ghc-9.2.4/include/
       > error: error: invalid argument '-std=c++17' not allowed with 'C'
       >
       For full logs, run 'nix log /nix/store/65396b182w528nbmc2cplv5kvd60i5pq-nix-serve-ng-1.0.0.drv'.
building '/nix/store/fa95b1nc90njffgryy3yyi2qf8y91lwj-spacecookie-1.0.0.2.drv'...
error: builder for '/nix/store/5b38vlx43qwarxbyrwnhbv3y991bm4g0-regex-rure-0.1.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Using tar found on system at:
       > /nix/store/qzg00x5x31hh6khy493m8iyn5ikirg3r-gnutar-1.34/bin/tar
       > No uhc found
       > building
       > Preprocessing library for regex-rure-0.1.2.0..
       > c2hs: C header contains errors:
       >
       > /nix/store/cf3kc56v1f51x68v6yvmjn1rzwfd864i-libSystem-11.0.0/include/mach/arm/_structs.h:443: (column 2) [ERROR]  >>> Syntax error !
       >   The symbol `__uint128_t' does not fit here.
       >
       For full logs, run 'nix log /nix/store/5b38vlx43qwarxbyrwnhbv3y991bm4g0-regex-rure-0.1.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/5ldd0x6n1qvba5y9fdyszv1adv1pcpgm-jacinda-1.2.0.0.drv' failed to build
error: builder for '/nix/store/fa95b1nc90njffgryy3yyi2qf8y91lwj-spacecookie-1.0.0.2.drv' failed with exit code 1;
       last 10 log lines:
       >         spacecookie's exit code indicates SIGTERM
       >         expected: ExitFailure (-15)
       >          but got: ExitFailure 1
       >
       >       Use -p '/spacecookie server behaves as expected/' to rerun this test only.
       >
       > 1 out of 7 tests failed (234.55s)
       > Test suite test: FAIL
       > Test suite logged to: dist/test/spacecookie-1.0.0.2-test.log
       > 0 of 1 test suites (0 of 1 test cases) passed.
       For full logs, run 'nix log /nix/store/fa95b1nc90njffgryy3yyi2qf8y91lwj-spacecookie-1.0.0.2.drv'.
error: builder for '/nix/store/vjvnc6z6ip37cn2c3bvd2bnwd23npxkg-avr-stage-static-gcc-11.3.0.drv' failed with exit code 2;
       last 10 log lines:
       >   ^
       > ../../gcc-11.3.0/gcc/gimple.h:3699:10: warning: array index 3 is past the end of the array (which contains 1 element) [-Warray-bounds]
       >   return gs->op[3];
       >          ^      ~
       > ../../gcc-11.3.0/gcc/gimple.h:316:3: note: array 'op' declared here
       >   tree GTY((length ("%h.num_ops"))) op[1];
       >   ^
       > 21 warnings generated.
       > make[1]: *** [Makefile:4426: all-gcc] Error 2
       > make: *** [Makefile:957: all] Error 2
       For full logs, run 'nix log /nix/store/vjvnc6z6ip37cn2c3bvd2bnwd23npxkg-avr-stage-static-gcc-11.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/nawdcxspvxafkm6d86aw5qmwfmaajbhy-avr-stage-static-gcc-wrapper-11.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6lcq9bhrldgm9y9m325x2rqkb2wrsg2q-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ch1l2p62lgvgwdyfjygy4dwn3840n32x-avr-libc-avr-2.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kh785ydapaf60vcyxn2zch73c4jcdp93-avr-binutils-wrapper-2.39.drv' failed to build
error: 2 dependencies of derivation '/nix/store/lar32mpmk49j22ka84c0wmspd7agiaw0-avr-stage-final-gcc-11.3.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/aqchk8gmpc1m7djd9k4dsncr2pn3h2bz-avr-stage-final-gcc-wrapper-11.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q8mfxjigazn994ywpw7a62akjggmdyc6-klipper-genconf.drv' failed to build
error: builder for '/nix/store/mkyj127cnkdi6g94av4y43yx9bfjw8f3-Agda-2.6.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > [399 of 401] Compiling Agda.Compiler.JS.Compiler ( src/full/Agda/Compiler/JS/Compiler.hs, dist/build/Agda/Compiler/JS/Compiler.o, dist/build/Agda/Compiler/JS/Compiler.dyn_o )
       > [400 of 401] Compiling Agda.Compiler.Builtin ( src/full/Agda/Compiler/Builtin.hs, dist/build/Agda/Compiler/Builtin.o, dist/build/Agda/Compiler/Builtin.dyn_o )
       > [401 of 401] Compiling Agda.Main        ( src/full/Agda/Main.hs, dist/build/Agda/Main.o, dist/build/Agda/Main.dyn_o )
       > Preprocessing executable 'agda' for Agda-2.6.2.2..
       > Building executable 'agda' for Agda-2.6.2.2..
       > [1 of 1] Compiling Main             ( src/main/Main.hs, dist/build/agda/agda-tmp/Main.o )
       > Linking dist/build/agda/agda ...
       > /nix/store/fb4rdxr69sy1vsi98z3njxjzdq3rj3ah-clang-wrapper-11.1.0/bin/ld: line 256: 92241 Segmentation fault: 11  /nix/store/dkmq62ibx58cmci1nq1rbwsc0y067r85-cctools-binutils-darwin-973.0.1/bin/ld ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
       > clang-11: error: linker command failed with exit code 139 (use -v to see invocation)
       > `cc' failed in phase `Linker'. (Exit code: 139)
       For full logs, run 'nix log /nix/store/mkyj127cnkdi6g94av4y43yx9bfjw8f3-Agda-2.6.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/zrqx76myf1j9czvwrnvz7qf2z8nb1j5z-agdaWithPackages-2.6.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dn2g0z4brak40r8li22f7l95m3x0mkkq-emacs-agda-mode-2.6.2.2.drv' failed to build
error: 14 dependencies of derivation '/nix/store/s5sjjaqnfc376py7559dlyn4n24lxviv-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kwr570dwjs9i1ammbigqasj9xzqb0vqm-review-shell.drv' failed to build
37 packages marked as broken and skipped:
cedille diagrams-builder emacsPackages.cedille emacsPackages.shm ghostwriter gssdp-tools gssdp_1_6 hledger-iadd hyper-haskell-server-with-packages icepeak idris ldgallery madlang matterhorn napari nix-delegate nix-linter notcurses petrinizer python310Packages.napari python310Packages.napari-npe2 python310Packages.validphys2 python39Packages.napari python39Packages.napari-npe2 python39Packages.validphys2 stack2nix stutter stylish-cabal tamarin-prover taskell tlaps tweet-hs uuagc uusi validphys2 vimPlugins.stylish-haskell vimPlugins.stylishHaskell

14 packages failed to build:
agda echidna emacsPackages.agda2-mode fishPlugins.fishtape_3 fishPlugins.fzf-fish gitit hledger-check-fancyassertions isabelle isabelle-components.isabelle-linter jacinda klipper-genconf nix-serve-ng spacecookie trenchbroom

got build log for '/nix/store/yacyp13zpfsgq608654y6c35q1zl8kb1-actionlint-1.6.22.drv' from 'daemon'
error: build log of '/nix/store/zrqx76myf1j9czvwrnvz7qf2z8nb1j5z-agdaWithPackages-2.6.2.2.drv' is not available
error: build log of '/nix/store/hmk3z6ancssjrhy6a5m7v2jzrfay7n8g-agdaWithPackages-2.6.2.2' is not available
got build log for '/nix/store/4s7ksab3qafp2ifv1c3624xzhisbc490-apksigcopier-1.1.0.drv' from 'daemon'
got build log for '/nix/store/d3xbjdbih5qxjrp49zw4k14lykrcy006-arion-0.2.0.0.drv' from 'daemon'
got build log for '/nix/store/8x76inlwzkg9a7wgrdyinhybwmfrdhz3-bashblog-unstable-2022-03-26.drv' from 'daemon'
got build log for '/nix/store/348j90z8g2wvimj378820l2bpwwbjbl9-bench-1.0.12.drv' from 'daemon'
got build log for '/nix/store/nrp0y5ffhl62qfh26yxksiw78azbknn8-bgnet-3.1.2.drv' from 'daemon'
got build log for '/nix/store/brjqjpdalxhp906876lsbjami1dbiygb-blucontrol-with-packages-9.2.4.drv' from 'daemon'
got build log for '/nix/store/n6fp2f5ww7iqk668p75fpks6w9727814-bup-0.32.drv' from 'daemon'
got build log for '/nix/store/2crjcj1iwlr39pbyp7npkinmr9yh8fps-cabal-install-3.8.1.0.drv' from 'daemon'
got build log for '/nix/store/ijwq3p01c7fm0dwaqp1ar1mx0k4hkhiq-cabal2nix-2.19.1.drv' from 'daemon'
got build log for '/nix/store/ynx89qxyk9sra3cxbh9nijcyraysz3r2-cabal2nix-2.19.1.drv' from 'daemon'
got build log for '/nix/store/zh585ny9n1n786vmbjmhsrbcm20wab3b-cachix-1.1.drv' from 'daemon'
got build log for '/nix/store/k9rl4ljr2piksvycdsrrgxfljxai8i14-carp-0.5.5.drv' from 'daemon'
got build log for '/nix/store/mk23jbwrnswm549bg6knk01naw0lqjr8-client-ip-echo-0.1.0.5.drv' from 'daemon'
got build log for '/nix/store/8c9mq8bsyc7xgy4g5ff75y10288ghvmp-coursera-dl-0.11.5.drv' from 'daemon'
got build log for '/nix/store/x6nlya2rcvskah8smq9idi62gzh98rzl-darcs-2.16.5.drv' from 'daemon'
got build log for '/nix/store/vkl63afnjdjqynyamcbj1vbv1vm283rj-darcs-to-git-2015-06-04.drv' from 'daemon'
got build log for '/nix/store/rcl8wmar410yx8b49s4rl7f7zjs86jvh-dconf2nix-0.0.12.drv' from 'daemon'
got build log for '/nix/store/2d19a1974vq9bzyacp7vi3m5vjgk0176-dhall-1.41.2.drv' from 'daemon'
got build log for '/nix/store/ifagz6h5vrzsc6h48s5bs01jlyrrdr2j-dhall-bash-1.0.40.drv' from 'daemon'
got build log for '/nix/store/7h1gsblplg8zz9bdynw2dg14srqiyznz-dhall-docs-1.0.10.drv' from 'daemon'
got build log for '/nix/store/99ac5yhzrflh5vh0pkbwcpfp15g4g7zn-dhall-json-1.7.11.drv' from 'daemon'
got build log for '/nix/store/20w321r00hapqphc7y2hrp4jwcv5r39s-dhall-lsp-server-1.1.2.drv' from 'daemon'
got build log for '/nix/store/5zi3is4894agn1gbkp9klc9drcrl5rbn-dhall-nix-1.1.25.drv' from 'daemon'
got build log for '/nix/store/kdapj1i8h231lpf4z3yk3im3qywr697g-dhall-nixpkgs-1.0.9.drv' from 'daemon'
got build log for '/nix/store/1y9gj9l07zr04pq2iw7p3mhyl8shrdp9-Prelude-v20.1.0.drv' from 'daemon'
got build log for '/nix/store/pwywdp3qhi0g42l34zs9lbjj6c1icc65-cloudformation-0.9.64.drv' from 'daemon'
got build log for '/nix/store/xm1rxgiaj59am1wvbj2qa63gqayync24-grafana-49a3ee4801cf64f479e3f0bad839a5dd8e5b4932.drv' from 'daemon'
got build log for '/nix/store/1y8a6hnxw582s6zq120ckxq2bfm6n8v4-dhall-kubernetes-3.0.0-3c6d09a9409977cdde58a091d76a6d20509ca4b0.drv' from 'daemon'
got build log for '/nix/store/95kfazflvx39gwdfhh1kajypnwgw8vhi-dogdns-unstable-2021-10-07.drv' from 'daemon'
got build log for '/nix/store/8m09fb8dwbcdq036jsnpjm36ci6y4vpw-echidna-2.0.4.drv' from 'daemon'
got build log for '/nix/store/i5svd3wqsv0n5g12ixbg5nw4vzivz087-eget-1.3.1.drv' from 'daemon'
got build log for '/nix/store/vpa467gyzv7ca4mxsnaas2a43035h0zh-elm2nix-0.3.0.drv' from 'daemon'
error: build log of '/nix/store/dn2g0z4brak40r8li22f7l95m3x0mkkq-emacs-agda-mode-2.6.2.2.drv' is not available
error: build log of '/nix/store/1yjrxbcvz8xnysiw2cddhrjqc2rkskd3-emacs-agda-mode-2.6.2.2' is not available
got build log for '/nix/store/290x1fb7a53d3pa6458jp3q9lml6gxdy-emacs-hindent-5.3.4.drv' from 'daemon'
got build log for '/nix/store/6cwx7bh6apqd0rns7k261av498g5xbff-emanote-1.0.0.0.drv' from 'daemon'
got build log for '/nix/store/yz5xffyzwsbyxgy4cbhrf1l4gr88v6ym-exa-0.10.1.drv' from 'daemon'
got build log for '/nix/store/rx9fdfimjl67i9y5nzg8a9rhwa11k84w-fend-1.1.3.drv' from 'daemon'
got build log for '/nix/store/704dh6pl822ann4pqp270nn89drmhf7l-fffuu-unstable-2018-05-26.drv' from 'daemon'
got build log for '/nix/store/cg9k5cxrxasg83s5hdgazycmqs88m48k-fishplugin-bass-unstable-2021-02-18.drv' from 'daemon'
got build log for '/nix/store/sdn7wf10kl21gflkailfnxbp77q9hkav-fishplugin-done-1.16.5.drv' from 'daemon'
got build log for '/nix/store/6zr9r3ga0c7hcq14fgnmqj64bmi12h6i-fishplugin-fishtape-2.1.3.drv' from 'daemon'
got build log for '/nix/store/rdq5zx8g9y7nlb1pmizr6cmzjkz25lbx-fishplugin-fishtape-3.0.1.drv' from 'daemon'
error: build log of '/nix/store/zs6axfdjsd3vc5dx6il2rr698z1vimyi-fishplugin-fzf.fish-9.2.drv' is not available
error: build log of '/nix/store/mcs6lh17jnjq06mk1jb67kcc1vk913fd-fishplugin-fzf.fish-9.2' is not available
got build log for '/nix/store/f062x7drys67hly5s61bw6clqkaki5nx-futhark-0.22.7.drv' from 'daemon'
got build log for '/nix/store/f9aq2xh6cri7q1j3ndamr93vbsdfcx7l-gg-scm-1.3.0.drv' from 'daemon'
got build log for '/nix/store/72f48gcbs121ws1cvz48rbgjcjznlwcg-ghc-9.2.4.drv' from 'daemon'
got build log for '/nix/store/hfjq1bzc9y2jhagiddp03j5pcfazvcc2-ghcid-0.8.7.drv' from 'daemon'
got build log for '/nix/store/jjllpkawdzwvxi9z01v7gwwkwnjrpwsj-git-annex-10.20221212.drv' from 'daemon'
got build log for '/nix/store/l55g2hn5x39ggchjrv0dmifiny8f9kb8-git-brunch-1.6.0.0.drv' from 'daemon'
got build log for '/nix/store/x744x75kbmwjbcl07r7jx9zql5hfwziw-git-ftp-1.6.0.drv' from 'daemon'
got build log for '/nix/store/58819hjrnbw7haymn4dmyf1qizc8wixb-git-open-2.1.0.drv' from 'daemon'
got build log for '/nix/store/c5hjx051h4yynqipgnjqq5040r4pw2vl-gitit-0.15.1.0.drv' from 'daemon'
got build log for '/nix/store/m9wn5bbcqfrkwk28sgczh34b5zms22qg-glirc-2.39.0.1.drv' from 'daemon'
got build log for '/nix/store/01vbg54c1kq5bc2d8dy7hxq9ks4yb5sw-gocryptfs-2.3.drv' from 'daemon'
got build log for '/nix/store/g6yrhd2yd0fxxl32cz6sfjcz1r6nmd3d-hadolint-2.12.0.drv' from 'daemon'
got build log for '/nix/store/wjc5qrkx83xfh1j84c25m9bb8plpcx9q-haskell-ci-0.14.3.drv' from 'daemon'
got build log for '/nix/store/2bcw4y57wlgpmqqvdfbbf0qz93im03lv-haskell-language-server-1.9.0.0.drv' from 'daemon'
got build log for '/nix/store/lw6wr5gvhxaszxrzaidg0mqb9ws8lj07-hercules-ci-cli-0.3.5.drv' from 'daemon'
got build log for '/nix/store/kj1cyb4s5arnmqfsjklkf3yd87kg9vzx-hercules-ci-agent-0.9.10.drv' from 'daemon'
got build log for '/nix/store/gvvp8amr8zhgf4wwqlii7y81y4ypd8k3-hinit-0.2.2.drv' from 'daemon'
got build log for '/nix/store/qf3lf8j12qjxl6n3g8yhz825fadklysa-hledger-1.27.1.drv' from 'daemon'
error: build log of '/nix/store/miv349p5ybgkn48h52m8n7lzjmlr1zvp-hledger-check-fancyassertions-1.27.1.drv' is not available
error: build log of '/nix/store/5zbzh3fy66b0p87pz8sjxvgsfrn32i5h-hledger-check-fancyassertions-1.27.1' is not available
got build log for '/nix/store/7lj9jcrxxz0h5nm08w9fgk8ml9xgkza1-hledger-interest-1.6.4.drv' from 'daemon'
got build log for '/nix/store/58yrkl6vy002s3bpb7si4g3jvzpp4zch-hledger-ui-1.27.1.drv' from 'daemon'
got build log for '/nix/store/r5q1zx6f13qfxpbqf396h5nscngfd483-hledger-web-1.27.1.drv' from 'daemon'
got build log for '/nix/store/bqsk75ldp48n49zg09x634125bzn3rss-hlint-3.4.1.drv' from 'daemon'
got build log for '/nix/store/pa48b5rwck48khnzshz07frjp8sq7f5m-hpack-0.35.1.drv' from 'daemon'
got build log for '/nix/store/yy31w88nx74fcclpaa0s8xvhwb9jyyfb-http-prompt-2.1.0.drv' from 'daemon'
got build log for '/nix/store/m5nhd1fsa1lnkcr63cw4rwds9l4ifsdc-python3.10-httpie-3.2.1.drv' from 'daemon'
got build log for '/nix/store/nbpjikw39prn6p5l5ii7gk07zahjx3pg-ihaskell-with-packages.drv' from 'daemon'
got build log for '/nix/store/sn2cckdp48c70bbfbx0g85r31qac808l-isabelle-2022.drv' from 'daemon'
error: build log of '/nix/store/fcqcs8ffq3yl69z08d3mfa66vjs301nq-isabelle-linter-unstable-2022-09-05.drv' is not available
error: build log of '/nix/store/jklxzqxw6bghnf6ngm0lrwahccz4sxii-isabelle-linter-unstable-2022-09-05' is not available
error: build log of '/nix/store/5ldd0x6n1qvba5y9fdyszv1adv1pcpgm-jacinda-1.2.0.0.drv' is not available
error: build log of '/nix/store/h1wciq3jd3cr4hwqw9jjqp0icn99ig62-jacinda-1.2.0.0' is not available
got build log for '/nix/store/xnrr0rbsg9p8mmp784dq7xyg7gqxls9w-jl-0.1.0.drv' from 'daemon'
got build log for '/nix/store/67l98d1rf2yaf5sl5iralzllimc6ypzg-jo-1.9.drv' from 'daemon'
got build log for '/nix/store/w06qzpkwj5klwkrgsf0hcs152pz9fcyp-json2yaml-0.3.2.3.drv' from 'daemon'
error: build log of '/nix/store/q8mfxjigazn994ywpw7a62akjggmdyc6-klipper-genconf.drv' is not available
error: build log of '/nix/store/jw18m2j8ghr7qhkrncd7fb8i8dry5s88-klipper-genconf' is not available
got build log for '/nix/store/fnrp6k2q9cw3l6faasyhr3xzji2ph5ih-koka-2.4.0.drv' from 'daemon'
got build log for '/nix/store/4pjqb9y08rnxjxgi1kwayjmnm3ghz8s0-krank-0.3.0.drv' from 'daemon'
got build log for '/nix/store/z5hx6mifjv8qlkk10chh4qzxl83sxy2r-lambdabot-5.3.1.drv' from 'daemon'
got build log for '/nix/store/k70kan2r2sy5bzmz1zwmjg33wvqhsl6j-ledger-autosync-1.0.3.drv' from 'daemon'
got build log for '/nix/store/i277739zfr8asl7cs17bbw28n6mbgb94-lhs2tex-1.24.drv' from 'daemon'
got build log for '/nix/store/5bjgnqp5rd5dbhhajyh84rgix03rc8n4-lsd-0.23.1.drv' from 'daemon'
got build log for '/nix/store/xi9pxfwblfrhpkybkla7i0rnrsyx0d8l-memo-0.8.drv' from 'daemon'
got build log for '/nix/store/j7g0mw605dr9b5j0akrv0339hqyr97mr-mp3fs-1.1.1.drv' from 'daemon'
got build log for '/nix/store/3bxlgagm9lx61jbxc8h0mbq47ql7y6yf-mpdcron-20161228.drv' from 'daemon'
got build log for '/nix/store/1n73f5xmdz7b4s1f0xapkd9ys5ryz616-mueval-env.drv' from 'daemon'
got build log for '/nix/store/z3l94hwfv2d9kbc6ijc4hc50f3b8y45a-Naproche-SAD-2022-10-24.drv' from 'daemon'
got build log for '/nix/store/ia9wjm4nbjb07gbgqiarysvfqh63mn5p-niv-0.2.21.drv' from 'daemon'
got build log for '/nix/store/h81zybbxayxzl4jl5g3rff4m74vw93ib-nix-deploy-1.0.6.drv' from 'daemon'
got build log for '/nix/store/adiv4cyn5rsrnq8yph8hx7z31k8qhyw7-nix-diff-1.0.18.drv' from 'daemon'
got build log for '/nix/store/2324is06ipfndnxzr109q1w2ghg0g5y8-nix-info.drv' from 'daemon'
got build log for '/nix/store/2dssk9sh0yq25zkzqwnrcz9cb6x4v8xn-nix-output-monitor-2.0.0.5.drv' from 'daemon'
got build log for '/nix/store/xgp1qaz9dvrr088p12mqnp5krqqihqm4-nix-script-2020-03-23.drv' from 'daemon'
got build log for '/nix/store/65396b182w528nbmc2cplv5kvd60i5pq-nix-serve-ng-1.0.0.drv' from 'daemon'
got build log for '/nix/store/i1jh31pmzms34a4x46p8c8amby7ffazv-nix-tree-0.3.1.drv' from 'daemon'
got build log for '/nix/store/0f6xw13x7d3hbjibxclh1vshgch3cq3q-nixfmt-0.5.0.drv' from 'daemon'
got build log for '/nix/store/3953n5nf758pqdp7kfbfvc0ff3b3wkkn-nominatim-4.0.1.drv' from 'daemon'
got build log for '/nix/store/38waw9mz1f20nqzacnzpcs4m0rbdn4fh-nota-1.0.drv' from 'daemon'
got build log for '/nix/store/8xkj5ljg33wzihkmgk2v70zfyhvh1rgv-nvfetcher-0.5.0.0.drv' from 'daemon'
got build log for '/nix/store/y8xqr44zazv8jii06373918y3zik1ckr-ormolu-0.5.0.1.drv' from 'daemon'
got build log for '/nix/store/9c21wgm1321ywq61h78hx76by1w3kw8p-osmium-tool-1.14.0.drv' from 'daemon'
got build log for '/nix/store/p9yv1cr7ac20bkvv31hg7kych5g8f774-pandoc-2.19.2.drv' from 'daemon'
got build log for '/nix/store/7rqpa6mdk5z0hw0na0v35cc57awvbprx-pass-checkup-0.2.2.drv' from 'daemon'
got build log for '/nix/store/4x1ri7nv6f5vjhnry777bqd3p7qvv1hd-pinboard-notes-backup-1.0.5.6.drv' from 'daemon'
got build log for '/nix/store/1m10xq89aqvf335xwxl42ik8m5n1c2j5-place-cursor-at-1.0.1.drv' from 'daemon'
got build log for '/nix/store/m9nfh3bairqcf320v2r708chy2rcmycx-pretty-simple-4.1.2.0.drv' from 'daemon'
got build log for '/nix/store/jnmvvwvl6mkp5d21ws74z1z8pwp7qj92-purenix-1.1.drv' from 'daemon'
got build log for '/nix/store/asb807nfd5xkbqq6ss8j17bv4ljmhx02-python3.10-git-annex-adapter-0.2.2.drv' from 'daemon'
got build log for '/nix/store/kg59v9mnp902i2pvdfbk16gkpm2s84bb-python3.10-httpie-ntlm-1.0.2.drv' from 'daemon'
got build log for '/nix/store/v925168xsdjly9jcj62vw9pwhb17zd2z-python3.10-jupyter-lsp-1.5.1.drv' from 'daemon'
got build log for '/nix/store/z0v6pp3v3vsq2ligabadksz8ma1iiqk1-python3.10-jupyter-server-mathjax-0.2.6.drv' from 'daemon'
got build log for '/nix/store/a9n89516iz4k8x2flg0v7bfrs4bmqkha-python3.10-jupyter_server-1.19.1.drv' from 'daemon'
got build log for '/nix/store/7d665hg16sz48pc1qfxqxxpagqznhraj-python3.10-jupyterlab-3.5.2.drv' from 'daemon'
got build log for '/nix/store/84fnym23hpvnbm8zygjphgmz5779gwig-python3.10-jupyterlab-git-0.39.2.drv' from 'daemon'
got build log for '/nix/store/afkpva3ydl4313qyand4m8fk1zii3q1y-python3.10-jupyterlab-lsp-3.10.2.drv' from 'daemon'
got build log for '/nix/store/2dk8wy14g15av6wa15h68p6xn3lanvaj-python3.10-jupyterlab_server-2.16.3.drv' from 'daemon'
got build log for '/nix/store/kq56fivs9360273p8a7lrmkai8dry4p4-python3.10-jupytext-1.14.1.drv' from 'daemon'
got build log for '/nix/store/an0dczscg9lr601abps9fjz9rafv66gg-python3.10-mkdocs-jupyter-0.22.0.drv' from 'daemon'
got build log for '/nix/store/r32b6hcz332wx3qmx0ldm40yrphg4000-python3.10-nbclassic-0.4.8.drv' from 'daemon'
got build log for '/nix/store/sj7i6qm71fr4wg9fcvxjc3imxnxw57mm-python3.10-nbdime-3.1.1.drv' from 'daemon'
got build log for '/nix/store/n5yc74wrc9vw0j6mmmd67xhknfrfh0nx-python3.10-notebook-shim-0.1.0.drv' from 'daemon'
got build log for '/nix/store/wmzj67fbdvyjrqmwyw7mgmb9ad4xxyp8-python3.10-pelican-4.8.0.drv' from 'daemon'
got build log for '/nix/store/f7gbnrpcxnvmh6zhs0vzpb760i3r1hn8-python3.10-pypandoc-1.10.drv' from 'daemon'
got build log for '/nix/store/j5hsdafgh0m7qhqkfv0rgdb76sha6ygc-python3.10-pytm-1.2.0.drv' from 'daemon'
got build log for '/nix/store/jh1wih68z3bfhvb47qmprjw9x1v0nbhj-python3.10-pytomlpp-1.0.6.drv' from 'daemon'
got build log for '/nix/store/szx1im4hrzixbb2k8adpbglcip4gfvw0-python3.10-reportengine-0.30.dev0.drv' from 'daemon'
got build log for '/nix/store/yhx6khaffmfzscswyx1x1lkwl170api7-python3.9-git-annex-adapter-0.2.2.drv' from 'daemon'
got build log for '/nix/store/wri2w3vfjd6748a1gkbp9dd88sm0irpf-python3.9-httpie-3.2.1.drv' from 'daemon'
got build log for '/nix/store/0bg8zksy110l49v2x8d0dmj8lynqzqlq-python3.9-httpie-ntlm-1.0.2.drv' from 'daemon'
got build log for '/nix/store/9x7anngc3a3plr8fryhmlfsq8nph7ykv-python3.9-jupyter-lsp-1.5.1.drv' from 'daemon'
got build log for '/nix/store/wy5a23dcq1vm752vva2qxrvjrf5xnnx7-python3.9-jupyter-server-mathjax-0.2.6.drv' from 'daemon'
got build log for '/nix/store/78qfxc5kvlzr5a9aqhpsiy3gzla1pgbm-python3.9-jupyter_server-1.19.1.drv' from 'daemon'
got build log for '/nix/store/185i4zrybf2h96yfwlld3633rsbnm5a5-python3.9-jupyterlab-3.5.2.drv' from 'daemon'
got build log for '/nix/store/hk7d05f923h73fi9q8031lc7mdkijpxq-python3.9-jupyterlab-git-0.39.2.drv' from 'daemon'
got build log for '/nix/store/mi18hy888pbnsqgc73mh0kzkpihgmsk0-python3.9-jupyterlab-lsp-3.10.2.drv' from 'daemon'
got build log for '/nix/store/6dsdqcwx0jazppmkr3wd0npa07vlpy06-python3.9-jupyterlab_server-2.16.3.drv' from 'daemon'
got build log for '/nix/store/wmjqhya9ry9kf0k5wwh2ggr5p7l9qmqn-python3.9-jupytext-1.14.1.drv' from 'daemon'
got build log for '/nix/store/an83cl6jrifm9cdb40vch570dbxn1zrk-python3.9-mkdocs-jupyter-0.22.0.drv' from 'daemon'
got build log for '/nix/store/2gyi4dn55d7bji4yyygmlzzca584mrp7-python3.9-nbclassic-0.4.8.drv' from 'daemon'
got build log for '/nix/store/m409gxw205pv1jw68ssr0mqhzcir60dz-python3.9-nbdime-3.1.1.drv' from 'daemon'
got build log for '/nix/store/8saava3359x2gms2mvr6zlzqk8brb6pa-python3.9-notebook-shim-0.1.0.drv' from 'daemon'
got build log for '/nix/store/kmpm7cs80x156cb98f859cx5bf7wwhm6-python3.9-pelican-4.8.0.drv' from 'daemon'
got build log for '/nix/store/scg4dwjkghz1cl3d9dnyxs3w7hnxzr38-python3.9-pypandoc-1.10.drv' from 'daemon'
got build log for '/nix/store/ykl7wn8jixwfyfh6i99yq5lcqxvxn5yy-python3.9-pytm-1.2.0.drv' from 'daemon'
got build log for '/nix/store/p0xb11nbb0i7km6rzf3734qps3p779f5-python3.9-pytomlpp-1.0.6.drv' from 'daemon'
got build log for '/nix/store/idv81z22yvzc254662lg65cd9kfznzsi-python3.9-reportengine-0.30.dev0.drv' from 'daemon'
got build log for '/nix/store/36j89iwb3iwksm5k1k55f67gzg83lb0k-ripgrep-all-0.9.6.drv' from 'daemon'
got build log for '/nix/store/6bsx0yd48v1f97pfdfrg4cdap48zqh8p-shake-0.19.7.drv' from 'daemon'
got build log for '/nix/store/zg5jdy38piy89za8m3bah5h9bgkbqvvi-shellcheck-0.9.0.drv' from 'daemon'
got build log for '/nix/store/fa95b1nc90njffgryy3yyi2qf8y91lwj-spacecookie-1.0.0.2.drv' from 'daemon'
got build log for '/nix/store/4zdhxfzfhisp2fiscqg3jfnn4hdr5fs3-splot-0.3.14.drv' from 'daemon'
got build log for '/nix/store/2h7g63qx2jmkiq3gqi5izixgnkxfqapi-stack-2.9.1.drv' from 'daemon'
got build log for '/nix/store/6ilwmv0fy25jqlr90hh1x8vz6jswwhqg-stylish-haskell-0.14.3.0.drv' from 'daemon'
got build log for '/nix/store/0l6ndndadknzr7zx87pzc4lpxph13v1j-tldr-0.9.2.drv' from 'daemon'
got build log for '/nix/store/iaj5b09jgmk8q5ymg2h84b30rikxymzj-TrenchBroom-2022.1.drv' from 'daemon'
got build log for '/nix/store/kx04b6rm93apcbycmhl9gqh8sn37sm5g-update-nix-fetchgit-0.2.11.drv' from 'daemon'
got build log for '/nix/store/hvm0sb1z799p6709y0f6b9wip54ck34d-vaultenv-0.15.1.drv' from 'daemon'
got build log for '/nix/store/jfd1rcnspc0pbv12r67xxk0bpn13c9sn-vimplugin-cmp-pandoc.nvim-2022-05-03.drv' from 'daemon'
got build log for '/nix/store/711qcf49836rrm77l0pawgl9ss7q01dv-vimplugin-vim-stylish-haskell-2022-08-08.drv' from 'daemon'
got build log for '/nix/store/yjkm5nmcsiswk44y6g9c9kbp6idd3mch-vscode-extension-timonwong-shellcheck-0.26.3.drv' from 'daemon'
got build log for '/nix/store/q3r98bxq2b5ambm42q48nhlhxbpj5va7-wayback-machine-archiver-1.9.1.drv' from 'daemon'
got build log for '/nix/store/wq6pw9yz4x55sv1416cmn9gzsqjcpifc-wstunnel-0.4.1.0.drv' from 'daemon'
got build log for '/nix/store/fcl8mrzvipxnlykzqxsqx39n6x7xqvnq-xmonad-with-packages-9.2.4.drv' from 'daemon'
got build log for '/nix/store/6f9l0zvrbiwppq1fwsnr2hpgmhbjb35m-xmonadctl-0.17.1.drv' from 'daemon'
got build log for '/nix/store/cs8jwal1l0ylahzqgdwa2vr8ljsfpghn-zsh-git-prompt-0.4z.drv' from 'daemon'
error: Package ‘bgnet-3.1.2’ in /Users/mat/.cache/nixpkgs-review/pr-184041-11/nixpkgs/pkgs/data/documentation/bgnet/default.nix:29 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "bgnet"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/184041/head:refs/nixpkgs-review/1
$ git worktree add /Users/mat/.cache/nixpkgs-review/pr-184041-11/nixpkgs 40f705501855549af19b7348708c2000170d881d
$ nix-env --option system aarch64-darwin -f /Users/mat/.cache/nixpkgs-review/pr-184041-11/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff effc08acf897715841a20a8f2ea818d269f234b1
$ nix-env --option system aarch64-darwin -f /Users/mat/.cache/nixpkgs-review/pr-184041-11/nixpkgs -qaP --xml --out-path --show-trace --meta
206 packages updated:
actionlint agdaWithPackages apksigcopier arion bashblog-unstable bench bgnet blucontrol-with-packages bup cabal-install cabal2nix cabal2nix cachix carp cedille cedille-mode client-ip-echo cloudformation coursera-dl darcs darcs-to-git dconf2nix dhall dhall-bash dhall-docs dhall-json dhall-kubernetes dhall-lsp-server dhall-nix dhall-nixpkgs diagrams-builder dogdns-unstable echidna eget elm2nix emacs-agda-mode emacs-hindent emacs-shm emanote exa fend fffuu-unstable fishplugin-bass-unstable fishplugin-done fishplugin-fishtape fishplugin-fishtape fishplugin-fzf.fish futhark gg-scm ghc ghcid ghostwriter git-annex git-brunch git-ftp git-open gitit glirc gocryptfs grafana gssdp gssdp-tools hadolint haskell-ci haskell-language-server hercules-ci-agent hercules-ci-cli hinit hledger hledger-check-fancyassertions hledger-iadd hledger-interest hledger-ui hledger-web hlint hpack http-prompt httpie hyper-haskell-server-with-packages icepeak idris-with-packages ihaskell-with-packages isabelle isabelle-linter-unstable jacinda jl jo json2yaml klipper-genconf koka krank lambdabot ldgallery ledger-autosync lhs2tex lsd madlang matterhorn memo mp3fs mpdcron mueval-env napari Naproche-SAD niv nix-delegate nix-deploy nix-diff nix-info nix-linter nix-output-monitor nix-script nix-serve-ng nix-tree nixfmt nominatim nota notcurses nvfetcher ormolu osmium-tool pandoc pass-checkup petrinizer pinboard-notes-backup place-cursor-at Prelude-v20.1.0 pretty-simple purenix python3.10-git-annex-adapter python3.10-httpie python3.10-httpie-ntlm python3.10-jupyter-lsp python3.10-jupyter-server-mathjax python3.10-jupyterlab python3.10-jupyterlab-git python3.10-jupyterlab-lsp python3.10-jupyterlab_server python3.10-jupyter_server python3.10-jupytext python3.10-mkdocs-jupyter python3.10-napari python3.10-napari-npe2 python3.10-nbclassic python3.10-nbdime python3.10-notebook-shim python3.10-pelican python3.10-pypandoc python3.10-pytm python3.10-pytomlpp python3.10-reportengine python3.10-validphys2 python3.9-git-annex-adapter python3.9-httpie python3.9-httpie-ntlm python3.9-jupyter-lsp python3.9-jupyter-server-mathjax python3.9-jupyterlab python3.9-jupyterlab-git python3.9-jupyterlab-lsp python3.9-jupyterlab_server python3.9-jupyter_server python3.9-jupytext python3.9-mkdocs-jupyter python3.9-napari python3.9-napari-npe2 python3.9-nbclassic python3.9-nbdime python3.9-notebook-shim python3.9-pelican python3.9-pypandoc python3.9-pytm python3.9-pytomlpp python3.9-reportengine python3.9-validphys2 ripgrep-all shake shellcheck spacecookie splot stack stack2nix stutter stylish-cabal stylish-haskell tamarin-prover taskell tlaps tldr TrenchBroom tweet-hs update-nix-fetchgit uuagc uusi validphys2 vaultenv vimplugin-cmp-pandoc.nvim vimplugin-vim-stylish-haskell vimplugin-vim-stylish-haskell vimplugin-vim-stylish-haskell vscode-extension-timonwong-shellcheck wayback-machine-archiver wstunnel xmonad-with-packages xmonadctl zsh-git-prompt

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/mat/.cache/nixpkgs-review/pr-184041-11/build.nix

Link to currently reviewing PR:
]8;;https://github.com/NixOS/nixpkgs/pull/184041\https://github.com/NixOS/nixpkgs/pull/184041]8;;\

154 packages built:
actionlint apksigcopier arion bashblog bench bgnet blucontrol bup cabal-install cabal2nix cabal2nix-unwrapped cachix carp client-ip-echo coursera-dl darcs darcs-to-git dconf2nix dhall dhall-bash dhall-docs dhall-json dhall-lsp-server dhall-nix dhall-nixpkgs dhallPackages.Prelude dhallPackages.dhall-cloudformation dhallPackages.dhall-grafana dhallPackages.dhall-kubernetes dogdns eget elm2nix emacsPackages.hindent emanote exa fend fffuu fishPlugins.bass fishPlugins.done fishPlugins.fishtape futhark gg-scm ghc ghcid git-annex git-brunch git-ftp git-open glirc gocryptfs hadolint haskell-ci haskell-language-server hci hercules-ci-agent hinit hledger hledger-interest hledger-ui hledger-web hlint hpack http-prompt httpie ihaskell jl jo json2yaml koka krank lambdabot ledger-autosync lhs2tex lsd memo mp3fs mpdcron mueval naproche niv nix-deploy nix-diff nix-info-tested nix-output-monitor nix-script nix-tree nixfmt nominatim nota nvfetcher ormolu osmium-tool pandoc passExtensions.pass-checkup pinboard-notes-backup place-cursor-at pretty-simple purenix python310Packages.git-annex-adapter python310Packages.httpie-ntlm python310Packages.jupyter-lsp python310Packages.jupyter-server-mathjax python310Packages.jupyter_server python310Packages.jupyterlab python310Packages.jupyterlab-git python310Packages.jupyterlab-lsp python310Packages.jupyterlab_server python310Packages.jupytext python310Packages.mkdocs-jupyter python310Packages.nbclassic python310Packages.nbdime python310Packages.notebook-shim python310Packages.pelican python310Packages.pypandoc python310Packages.pytm python310Packages.pytomlpp python310Packages.reportengine python39Packages.git-annex-adapter python39Packages.httpie python39Packages.httpie-ntlm python39Packages.jupyter-lsp python39Packages.jupyter-server-mathjax python39Packages.jupyter_server python39Packages.jupyterlab python39Packages.jupyterlab-git python39Packages.jupyterlab-lsp python39Packages.jupyterlab_server python39Packages.jupytext python39Packages.mkdocs-jupyter python39Packages.nbclassic python39Packages.nbdime python39Packages.notebook-shim python39Packages.pelican python39Packages.pypandoc python39Packages.pytm python39Packages.pytomlpp python39Packages.reportengine ripgrep-all shake shellcheck splot stack stylish-haskell tldr-hs update-nix-fetchgit vaultenv vimPlugins.cmp-pandoc-nvim vimPlugins.vim-stylish-haskell vscode-extensions.timonwong.shellcheck wayback-machine-archiver wstunnel xmonad-with-packages xmonadctl zsh-git-prompt

$ /nix/store/j5zrl15fzngbh39b56v0af4q2jdhh30k-nix-2.12.0/bin/nix-shell /Users/mat/.cache/nixpkgs-review/pr-184041-11/shell.nix
$ git worktree prune

```
@srid that is an excellent question, and I'm not really sure.
