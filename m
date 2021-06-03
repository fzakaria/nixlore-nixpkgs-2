From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Thu, 03 Jun 2021 09:12:00 +0000
Message-ID: <116274.c853718106@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-853718106
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC fails to build
```
make: *** [Makefile:124: all] Error 2
error: builder for '/nix/store/74yqsnn65ffm38y70hin8j6r7kka1fys-ghc-8.10.4.drv' failed with exit code 2;       last 10 log lines:
       > make[1]: *** [ghc.mk:367: bootstrapping/.] Error 1       > mkdir: ./includes/dist/build//.: No such file or directory (os error 2)
       > make[1]: *** [ghc.mk:367: includes/dist/build//.] Error 1       > mkdir: ./compiler/stage1/build//.: No such file or directory (os error 2)
       > mkdir: ./libraries/ghc-boot/dist-boot/build/GHC//.: No such file or directory (os error 2)       > make[1]: *** [ghc.mk:367: compiler/stage1/build//.] Error 1
       > make[1]: *** [ghc.mk:367: libraries/ghc-boot/dist-boot/build/GHC//.] Error 1       > mkdir: ./libraries/ghc-boot/dist-boot/build/GHC/Platform//.: No such file or directory (os error 2)
       > make[1]: *** [ghc.mk:367: libraries/ghc-boot/dist-boot/build/GHC/Platform//.] Error 1       > make: *** [Makefile:124: all] Error 2
       For full logs, run 'nix log /nix/store/74yqsnn65ffm38y70hin8j6r7kka1fys-ghc-8.10.4.drv'.
```
