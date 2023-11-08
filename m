From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-replay-source: init at 1.6.12
Date: Wed, 08 Nov 2023 07:38:04 +0000
Message-ID: <252191.c1801244678@nixpkgs.nixlore.dev>
In-Reply-To: <252191@nixpkgs.nixlore.dev>
References: <252191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252191#issuecomment-1801244678
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/ypd1hw8xpncra0hr2xyrpm0m776kvaf3-obs-replay-source-1.6.12.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /nix/store/gvzbyv3srf1svpafwrk7mpq7n50pxdjp-obs-studio-29.1.3/include/obs/obs-internal.h:28,
       >                  from /build/source/replay-filter-async.c:5:
       > /nix/store/gvzbyv3srf1svpafwrk7mpq7n50pxdjp-obs-studio-29.1.3/include/obs/util/uthash.h:24:10: fatal error: uthash/uthash.h: No such file or directory
       >    24 | #include <uthash/uthash.h>
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [CMakeFiles/replay-source.dir/build.make:132: CMakeFiles/replay-source.dir/replay-filter-async.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/replay-source.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/ypd1hw8xpncra0hr2xyrpm0m776kvaf3-obs-replay-source-1.6.12.drv'.
```
Guess obs-studio itself is the one missing uthash, not obs-replay-source.
