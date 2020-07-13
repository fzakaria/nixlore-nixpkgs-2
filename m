From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygogo: init at 0.13.2
Date: Mon, 13 Jul 2020 12:56:32 +0000
Message-ID: <91981.r447222170@nixpkgs.nixlore.dev>
In-Reply-To: <91981@nixpkgs.nixlore.dev>
References: <91981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91981#pullrequestreview-447222170
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-review` PR fails with:
```
builder for '/nix/store/9rx0vab2k0pbj2al86kcfraxcv7nh95x-python2.7-pkutils-1.1.0.drv' failed with exit code 1; last 10 log lines:
      TypeError: Expected str or VersionInfo instance, but got <type 'unicode'>
  
  
  Name         Stmts   Miss  Cover
  --------------------------------
  pkutils.py      86     11    87%
  ----------------------------------------------------------------------
  Ran 12 tests in 0.020s
  
  FAILED (failures=3)
cannot build derivation '/nix/store/kd40g88p01m2g7kn339dirz54mhkvxi3-env.drv': 1 dependencies couldn't be built
```
