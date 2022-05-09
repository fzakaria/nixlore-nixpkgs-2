From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treq: fix aarch64-darwin
Date: Mon, 09 May 2022 19:00:38 +0000
Message-ID: <172117.c1121463967@nixpkgs.nixlore.dev>
In-Reply-To: <172117@nixpkgs.nixlore.dev>
References: <172117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172117#issuecomment-1121463967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/86sm6jvvlvvfcja865fy91vgd6js167z-python3.9-treq-22.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       > Failure: twisted.trial.util.DirtyReactorAggregateError: Reactor was unclean.
       > Selectables:
       > <twisted.internet.process.ProcessReader object at 0x109c78a00>
       >
       > treq.test.test_treq_integration.HTTPSTreqIntegrationTests.test_cookie
       > -------------------------------------------------------------------------------
       > Ran 227 tests in 12.513s
       >
       > FAILED (errors=24, successes=204)
       For full logs, run 'nix log /nix/store/86sm6jvvlvvfcja865fy91vgd6js167z-python3.9-treq-22.2.0.drv'.
```
