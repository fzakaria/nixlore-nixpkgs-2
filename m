From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-replay-source: init at 1.6.12
Date: Wed, 08 Nov 2023 03:37:55 +0000
Message-ID: <252191.c1800959578@nixpkgs.nixlore.dev>
In-Reply-To: <252191@nixpkgs.nixlore.dev>
References: <252191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252191#issuecomment-1800959578
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252191` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-studio-plugins.obs-replay-source

  1 package built:

- libcaption
```console
error: builder for '/nix/store/1m9kq58fcg4j2m928glfn62hzlz8dxjp-obs-replay-source-1.6.12.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /nix/store/7bwdb8pgm30ij0522fdcv73zrki6akih-obs-studio-29.1.3/include/obs/obs-internal.h:28,
       >                  from /build/source/replay-filter-async.c:5:
       > /nix/store/7bwdb8pgm30ij0522fdcv73zrki6akih-obs-studio-29.1.3/include/obs/util/uthash.h:24:10: fatal error: uthash/uthash.h: No such file or directory
       >    24 | #include <uthash/uthash.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/replay-source.dir/build.make:132: CMakeFiles/replay-source.dir/replay-filter-async.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/replay-source.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/1m9kq58fcg4j2m928glfn62hzlz8dxjp-obs-replay-source-1.6.12.drv'.
```
https://hydra.nixos.org/build/239834968

@pschmitt Is this building for you? If so how are you getting uthash?
