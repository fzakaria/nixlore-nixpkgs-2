From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: fix test on darwin
Date: Sat, 04 Feb 2023 01:19:42 +0000
Message-ID: <213714.c1416584591@nixpkgs.nixlore.dev>
In-Reply-To: <213714@nixpkgs.nixlore.dev>
References: <213714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213714#issuecomment-1416584591
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/build/source/src/libponyrt/lang/socket.c:51:10: fatal error: 'linux/dn.h' file not found
#include <linux/dn.h>
         ^~~~~~~~~~~~
1 error generated.
make[3]: *** [src/libponyrt/CMakeFiles/libponyrt.dir/build.make:430: src/libponyrt/CMakeFiles/libponyrt.dir/lang/socket.c.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:393: src/libponyrt/CMakeFiles/libponyrt.dir/all] Error 2
```
@ofborg build ponyc ponyc.passthru.tests
