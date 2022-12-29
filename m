From: "harryprayiv" <harryprayiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages: multistate-0.8.0.4 broken
Date: Thu, 29 Dec 2022 19:05:59 +0000
Message-ID: <207971.c1367527539@nixpkgs.nixlore.dev>
In-Reply-To: <207971@nixpkgs.nixlore.dev>
References: <207971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207971#issuecomment-1367527539
X-GitHub-Login: harryprayiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what happens when I try to build past it using --impure?
```
error: builder for '/nix/store/nhd6k4p4rgk9z234fm01i8hl9agf53jl-multistate-0.8.0.4.drv' failed with exit code 1;
       last 10 log lines:
       > [1 of 1] Compiling Main             ( Setup.hs, /build/tmp.CTThTqwJmA/Main.o )
       > Linking Setup ...
       > configuring
       > configureFlags: --verbose --prefix=/nix/store/s511i11qc0b9gcbjxwvq42a3dp6hld0d-multistate-0.8.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/dd6yja21gdd23lvwdn1yz6q7fkisqq1v-multistate-0.8.0.4-doc/share/doc/multistate-0.8.0.4 --with-gcc=gcc --package-db=/build/tmp.CTThTqwJmA/package.conf.d --ghc-options=-j8 +RTS -A64M -RTS --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --ghc-options=-haddock --extra-lib-dirs=/nix/store/ifs2ghiwngx45a0bkq2lymf4gh8zdr9i-ncurses-6.3-p20220507/lib --extra-lib-dirs=/nix/store/2infxahfp9lj084xn3q9ib5ajks8447i-libffi-3.4.4/lib --extra-lib-dirs=/nix/store/4n2j62ghfgsk5amycf3zss01b3wp0846-gmp-with-cxx-6.2.1/lib --extra-lib-dirs=/nix/store/50h3rrcly4gvxh6xi2g16yxm7zv7ihvr-ghc-9.2.4/lib
       > Using Parsec parser
       > Configuring multistate-0.8.0.4...
       >
       > Setup: Encountered missing or private dependencies:
       > hspec >=2 && <2.9
       >
       For full logs, run 'nix log /nix/store/nhd6k4p4rgk9z234fm01i8hl9agf53jl-multistate-0.8.0.4.drv'.
error: 1 dependencies of derivation '/nix/store/ly5k1hld2grsrqr7gv7gqblzvjgccl1c-brittany-0.14.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9p0hxf7zivpd3hh7994bbxrn99hxgnxy-brittany-0.14.0.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c6j9yw2iyky5i2ifnxrpkgnrp8jd9yn2-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gwgiifzisw67m60dfnhx8axakya5d23a-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p3fckrzlg9z9g7lsvh2j81m6rhix1c7m-home-manager-generation.drv' failed to build
```
