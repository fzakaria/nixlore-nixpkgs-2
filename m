From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.12.6 -> 4.13.0
Date: Mon, 05 Oct 2020 13:02:07 +0000
Message-ID: <99059.c703616677@nixpkgs.nixlore.dev>
In-Reply-To: <99059@nixpkgs.nixlore.dev>
References: <99059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99059#issuecomment-703616677
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on master either, maybe my mac is broken? :D

```
../../lib/util/util_paths.c:71:11: error: use of undeclared identifier 'NSS_BUFLEN_PASSWD'
        char buf[NSS_BUFLEN_PASSWD] = {0};
                 ^
../../lib/util/util_paths.c:74:39: error: use of undeclared identifier 'NSS_BUFLEN_PASSWD'
        rc = getpwuid_r(getuid(), &pwd, buf, NSS_BUFLEN_PASSWD, &pwdbuf);
                                             ^
2 errors generated.

Waf: Leaving directory `/private/var/folders/w6/lfmbqhj93sz3vsx1zxtktjj0000111/T/nix-build-samba-4.12.5.drv-0/samba-4.12.5/bin/default'
Build failed
 -> task in 'samba-util.objlist' failed with exit status 1 (run with -v to display more information)
make: *** [Makefile:7: all] Error 1
builder for '/nix/store/r6iyqq24d1a2vca8mnrslvxw053yp1z8-samba-4.12.5.drv' failed with exit code 2
error: build of '/nix/store/r6iyqq24d1a2vca8mnrslvxw053yp1z8-samba-4.12.5.drv' failed
```
