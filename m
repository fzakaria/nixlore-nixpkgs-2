From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mailutils
Date: Fri, 31 Mar 2023 18:04:25 +0000
Message-ID: <223967.c1492392191@nixpkgs.nixlore.dev>
In-Reply-To: <223967@nixpkgs.nixlore.dev>
References: <223967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223967#issuecomment-1492392191
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant output is this failure in the test suite:
```
Running /build/mailutils-3.15/pop3d/testsuite/pop3d/read.exp ...
FAIL: PASS guessme
ERROR: Failed to authorize.
make[3]: *** [Makefile:1069: check-DEJAGNU] Error 1
make[3]: Leaving directory '/build/mailutils-3.15/pop3d/testsuite'
make[2]: *** [Makefile:1122: check-am] Error 2
make[2]: Leaving directory '/build/mailutils-3.15/pop3d/testsuite'
make[1]: *** [Makefile:1353: check-recursive] Error 1
make[1]: Leaving directory '/build/mailutils-3.15/pop3d'
make: *** [Makefile:1157: check-recursive] Error 1
```
I'm trying to bisect it to find what causes to error. Will report back.
