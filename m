From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Fri, 08 Oct 2021 07:28:16 +0000
Message-ID: <138849.c938410885@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#issuecomment-938410885
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest `molecule` version the `molecule-docker` checkPhase is starting but the tests are still failing:
```
  ImportError: cannot import name 'lru_cache' from 'molecule.util' (/nix/store/w8wl95k9a0r3fspyg4pahn1yy8g1gpv3-python3.9-molecule-3.5.2/lib/python3.9/site-packages/molecule/util.py)
  
  
  ----------------------------------------------------------------------
  Ran 1 test in 0.007s
  
  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
EDIT: ah, this is outdated too.
