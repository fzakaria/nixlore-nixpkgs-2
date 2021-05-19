From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.rasterio:_1.1.5_=E2=86=92_1.2.6?=
Date: Wed, 19 May 2021 01:27:13 +0000
Message-ID: <123589.r662699266@nixpkgs.nixlore.dev>
In-Reply-To: <123589@nixpkgs.nixlore.dev>
References: <123589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123589#pullrequestreview-662699266
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please address test errors:
```
       last 10 log lines:
       >     from shapely.geometry import shape
       > ModuleNotFoundError: No module named 'shapely'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 31 tests in 0.832s
       >
       > FAILED (errors=4)
       > Test failed: <unittest.runner.TextTestResult run=31 errors=4 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=31 errors=4 failures=0>
       For full logs, run 'nix log /nix/store/c3s9wf1q5nbws8li7p4k4702j4x935s0-python3.8-rasterio-1.2.3.drv'.
```
