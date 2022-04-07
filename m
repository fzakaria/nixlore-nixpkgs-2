From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.59.0 -> 1.60.0
Date: Thu, 07 Apr 2022 18:50:14 +0000
Message-ID: <167733.c1092088906@nixpkgs.nixlore.dev>
In-Reply-To: <167733@nixpkgs.nixlore.dev>
References: <167733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167733#issuecomment-1092088906
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg lib tests failure:

```
t2200-add-update.sh ................................ Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/17 subtests
[snip]
t2200-add-update.sh                              (Wstat: 256 Tests: 17 Failed: 1)
  Failed test:  15
  Non-zero exit status: 1
Files=939, Tests=23513, 61 wallclock secs ( 9.83 usr  3.26 sys + 509.15 cusr 1070.15 csys = 1592.39 CPU)
Result: FAIL
make[1]: *** [Makefile:53: prove] Error 1
make[1]: Leaving directory '/build/git-2.35.1/t'
make: *** [Makefile:2937: test] Error 2
builder for '/nix/store/dl2a77nj0mzccij7kpq76yzv3ykr68yd-git-minimal-2.35.1.drv' failed with exit code 2
        finished in 28.482 seconds
```

Guessing that's not related to this change…
