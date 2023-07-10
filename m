From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Mon, 10 Jul 2023 21:19:05 +0000
Message-ID: <241870.c1629746338@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1629746338
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today's output for `x86_64-linux`:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/241870/merge#man-db
error: builder for '/nix/store/dj07q7zzp3hcp2gbrggpbch0n9pz384n-man-db-2.11.2.drv' failed with exit code 2;
       last 10 log lines:
       > ============================================================================
       > make[4]: *** [Makefile:1977: test-suite.log] Error 1
       > make[4]: Leaving directory '/build/man-db-2.11.2/man/it'
       > make[3]: *** [Makefile:2085: check-TESTS] Error 2
       > make[3]: Leaving directory '/build/man-db-2.11.2/man/it'
       > make[2]: *** [Makefile:2216: check-am] Error 2
       > make[2]: Leaving directory '/build/man-db-2.11.2/man/it'
       > make[1]: *** [Makefile:2046: check-recursive] Error 1
       > make[1]: Leaving directory '/build/man-db-2.11.2/man'
       > make: *** [Makefile:1757: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/dj07q7zzp3hcp2gbrggpbch0n9pz384n-man-db-2.11.2.drv'.
```
