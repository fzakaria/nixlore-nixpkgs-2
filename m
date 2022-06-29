From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Wed, 29 Jun 2022 22:31:13 +0000
Message-ID: <179314.c1170559266@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1170559266
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've tried to build directly without nixpkgs-review. Result:
```
...
curl> Can't start ssh server due to lack of USER nameUse of uninitialized value $USER in substitution iterator at ./runtests.pl line 3453.
...
curl> TESTDONE: 1518 tests were considered during 816 seconds.
curl> TESTDONE: 1236 tests out of 1237 reported OK: 99%
curl> TESTFAIL: These test cases failed: 324
curl> make[1]: *** [Makefile:812: quiet-test] Error 1
curl> make[1]: Leaving directory '/private/tmp/nix-build-curl-7.84.0.drv-0/curl-7.84.0/tests'
curl> make: *** [Makefile:1696: test] Error 2
```
