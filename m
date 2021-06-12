From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.httpcore: 0.13.0 -> 0.13.4
Date: Sat, 12 Jun 2021 14:29:48 +0000
Message-ID: <126661.c860061200@nixpkgs.nixlore.dev>
In-Reply-To: <126661@nixpkgs.nixlore.dev>
References: <126661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126661#issuecomment-860061200
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/vwam75xi7yfjaw16vfn86gjpy16jq0s6-python3.9-anyio-3.1.0.drv' failed with exit code 1; last 10 log lines:
  running install tests
  no Makefile or custom installCheckPhase, doing nothing
  pythonCatchConflictsPhase
  pythonRemoveBinBytecodePhase
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  Check whether the following modules can be imported: anyio
  pytestCheckPhase
  Executing pytestCheckPhase
  Disabled tests path "--ignore=tests/streams/test_tls.py" does not exist. Aborting
```
