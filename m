From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde/gear: 22.04.3 -> 22.08.0
Date: Tue, 30 Aug 2022 12:42:47 +0000
Message-ID: <187453.c1231614510@nixpkgs.nixlore.dev>
In-Reply-To: <187453@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453#issuecomment-1231614510
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this building for everyone? ex: kleopatra ?

I am having:
```
/build/kleopatra-22.08.0/src/commands/refreshcertificatecommand.cpp:22:10: fatal error: QGpgME/RefreshOpenPGPKeysJob: No such file or directory
   22 | #include <QGpgME/RefreshOpenPGPKeysJob>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/kleopatra_bin.dir/build.make:897: src/CMakeFiles/kleopatra_bin.dir/commands/refreshcertificatecommand.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1125: src/CMakeFiles/kleopatra_bin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/rr3s5lnmdrkyn32ndrimkr2sk73fqmk7-kleopatra-22.08.0.drv' failed with exit code 2
```error in building kleopatra ( I guess cache.nixos.org too )
