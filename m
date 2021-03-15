From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bitarray: 1.7.0 -> 1.7.1
Date: Mon, 15 Mar 2021 00:18:52 +0000
Message-ID: <116356.c799010197@nixpkgs.nixlore.dev>
In-Reply-To: <116356@nixpkgs.nixlore.dev>
References: <116356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116356#issuecomment-799010197
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new build failures are unrelated to this update.

```
builder for '/nix/store/9pw9l11wqyfd1mz5l9sfqq8g7lg6803f-boolector-3.2.1.drv' failed with exit code 2; last 10 log lines:
      901 - write2.btor (Failed)
     902 - write21.btor (Failed)
    903 - write22.btor (Failed)
    904 - write23.btor (Failed)
    905 - write24.btor (Failed)
    907 - write4.btor (Failed)
     909 - write7.btor (Failed)
     927 - painc.smt2_i (Failed)
  Errors while running CTest
  make: *** [Makefile:105: test] Error 8
cannot build derivation '/nix/store/4q4kcdjznsh64ralaqxnraa1xqsdfnag-symbiyosys-2020.08.22.drv': 1 dependencies couldn't be built
```
