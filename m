From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.frozendict: 1.2 -> 2.0.6
Date: Sun, 15 Aug 2021 17:03:28 +0000
Message-ID: <134132.c899082119@nixpkgs.nixlore.dev>
In-Reply-To: <134132@nixpkgs.nixlore.dev>
References: <134132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134132#issuecomment-899082119
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/hs5bl1qwpi468azjs3firfg6n5xlb615-python3.9-OctoPrint-1.5.3.drv' failed with exit code 1; last 10 log lines:
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./OctoPrint-1.5.3-py2.py3-none-any.whl
  Requirement already satisfied: sarge==0.1.5post0 in /nix/store/x26x8vhr9266dhad00z68bsqbgg7xkjm-python3.9-sarge-0.1.5.post0/lib/python3.9/site-packages (from OctoPrint==1.5.3) (0.1.5.post0)
  Requirement already satisfied: psutil<6,>=5.7 in /nix/store/hnm6x0cw7m3nnsr2m3q0rlwk365ci9b4-python3.9-psutil-5.8.0/lib/python3.9/site-packages (from OctoPrint==1.5.3) (5.8.0)
  Requirement already satisfied: rsa==4.0 in /nix/store/d2vy701jmp1jpija5m2ccrkzinbq0ry2-python3.9-rsa-4.0/lib/python3.9/site-packages (from OctoPrint==1.5.3) (4.0)
  ERROR: Could not find a version that satisfies the requirement frozendict<2,>=1.2 (from octoprint) (from versions: none)
  ERROR: No matching distribution found for frozendict<2,>=1.2
```
```
builder for '/nix/store/6q1fx4gfrx4ifwcg6q0vc2kdajb0w84w-python3.9-canonicaljson-1.4.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/canonicaljson-1.4.0/canonicaljson.py", line 29, in _default
      return obj._dict
  AttributeError: 'frozendict.frozendict' object has no attribute '_dict'

  ----------------------------------------------------------------------
  Ran 7 tests in 0.004s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=7 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=7 errors=1 failures=0>
```
