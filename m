From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Sat, 28 Aug 2021 17:39:24 +0000
Message-ID: <135905.c907660985@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-907660985
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dmd` failed with
```
 ... runnable/test15779.d           -gx  -fPIC (-inline -release -g -O)==============================
Test 'runnable/test15779.d' failed. The logged output:
/private/tmp/nix-build-dmd-2.097.2.drv-0/dmd/generated/osx/release/64/dmd -conf= -m64 -Irunnable -gx  -fPIC  -odtest_results/runnable -oftest_results/runnable/test15779_0  runnable/test15779.d
test_results/runnable/test15779_0

==============================
Test 'runnable/test15779.d' failed: caught signal: -10

>>> TARGET FAILED: runnable/test15779.d
…
FAILED targets:
- runnable/test15779.d
make: *** [Makefile:208: run_all_tests] Error 1
```
