From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Tue, 18 Jan 2022 13:40:40 +0000
Message-ID: <136166.c1015422444@nixpkgs.nixlore.dev>
In-Reply-To: <136166@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#issuecomment-1015422444
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran local build with a simple version bump, seems to fail with
> 
> ```
> ============================================================================
> Testsuite summary for GNU coreutils 9.0
> ============================================================================
> # TOTAL: 632
> # PASS:  473
> # SKIP:  158
> # XFAIL: 0
> # FAIL:  1
> # XPASS: 0
> # ERROR: 0
> ============================================================================
> See ./tests/test-suite.log
> Please report to bug-coreutils@gnu.org
> ============================================================================
> make[4]: *** [Makefile:13580: tests/test-suite.log] Error 1
> make[4]: Leaving directory '/build/coreutils-9.0'
> make[3]: *** [Makefile:13688: check-TESTS] Error 2
> make[3]: Leaving directory '/build/coreutils-9.0'
> make[2]: *** [Makefile:13949: check-am] Error 2
> make[2]: Leaving directory '/build/coreutils-9.0'
> make[1]: *** [Makefile:13465: check-recursive] Error 1
> make[1]: Leaving directory '/build/coreutils-9.0'
> make: *** [Makefile:13951: check] Error 2
> ```

that failure was from the coreutils package not sdl2.
