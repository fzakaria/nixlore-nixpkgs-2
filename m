From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mbtileserver:_0.7.0_=E2=86=92_0.8.0?=
Date: Fri, 24 Dec 2021 07:18:16 +0000
Message-ID: <151799.c1000694036@nixpkgs.nixlore.dev>
In-Reply-To: <151799@nixpkgs.nixlore.dev>
References: <151799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151799#issuecomment-1000694036
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please show failed test log? Maybe we need to report it upstream. I have no aarch64 machine to reproduce.

Actually I also don't have one, but maybe you can check it from ofborg (open https://github.com/NixOS/nixpkgs/pull/151799/checks?check_run_id=4610380444, then click "View more details on OfBorg" at the bottom of the page), so here it is:

```
=== RUN   Test_CalcScaleResolution
    tile_test.go:112: calcScaleResolution returned unexpected scale: 6.163099245746973e+08 expected: 6.163099245746973e+08
    tile_test.go:112: calcScaleResolution returned unexpected scale: 1.540774811436743e+08 expected: 1.540774811436743e+08
--- FAIL: Test_CalcScaleResolution (0.00s)
FAIL
FAIL    github.com/consbio/mbtileserver/handlers        0.052s
FAIL
error: builder for '/nix/store/i7fx7hkz4ar5q66hsjmvz8zcc9mziska-mbtileserver-0.8.0.drv' failed with exit code 1;
```
