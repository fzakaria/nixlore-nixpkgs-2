From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 10:53:24 +0000
Message-ID: <102306.c720396393@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-720396393
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last failed build I see is:

```
  ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
  ld: library not found for -lunistring
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make[2]: *** [Makefile:624: doboot.shared] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-bigloo-4.3h.drv-0/bigloo-4.3h/comptime'
  make[1]: *** [Makefile:616: boot] Error 2
  make[1]: Leaving directory '/private/tmp/nix-build-bigloo-4.3h.drv-0/bigloo-4.3h/comptime'
  make: *** [Makefile:169: boot-c] Error 2
builder for '/nix/store/ji10s1mk80ldcd7mc0ia8dbyba12p604-perl5.30.3-Mac-Pasteboard-0.009.drv' failed with exit code 2; last 10 log lines:

  Test Summary Report
  -------------------
  t/basic.t     (Wstat: 256 Tests: 11 Failed: 1)
    Failed test:  11
    Non-zero exit status: 1
  Files=2, Tests=16,  1 wallclock secs ( 0.01 usr  0.01 sys +  0.12 cusr  0.20 csys =  0.34 CPU)
  Result: FAIL
  Failed 1/2 test programs. 1/16 subtests failed.
  make: *** [Makefile:1100: test_dynamic] Error 255
builder for '/nix/store/v558afp5759wh9ixz6bfy3nkn2mcdgr5-perl5.32.0-Mac-Pasteboard-0.009.drv' failed with exit code 2; last 10 log lines:

  Test Summary Report
  -------------------
  t/basic.t     (Wstat: 256 Tests: 11 Failed: 1)
    Failed test:  11
    Non-zero exit status: 1
  Files=2, Tests=16,  0 wallclock secs ( 0.01 usr  0.01 sys +  0.12 cusr  0.19 csys =  0.33 CPU)
  Result: FAIL
  Failed 1/2 test programs. 1/16 subtests failed.
  make: *** [Makefile:1101: test_dynamic] Error 255
cannot build derivation '/nix/store/4fnnc67hv23j9q42gai7b2vrfq25bwr7-kpcli-3.4.drv': 1 dependencies couldn't be built

```
