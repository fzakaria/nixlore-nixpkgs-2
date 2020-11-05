From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Thu, 05 Nov 2020 23:51:08 +0000
Message-ID: <101873.c722710824@nixpkgs.nixlore.dev>
In-Reply-To: <101873@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#issuecomment-722710824
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that when I try to build the unmodified slither-analyzer 0.6.12, I get a similar error:
```
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/slither-analyzer-0.6.12/dist /build/slither-analyzer-0.6.12
Processing ./slither_analyzer-0.6.12-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement crytic-compile>=0.1.8 (from slither-analyzer==0.6.12) (from versions: none)
ERROR: No matching distribution found for crytic-compile>=0.1.8 (from slither-analyzer==0.6.12)
builder for '/nix/store/pzlr4rnqrkq3g0ndjnz1d295sc2zimc0-python3.8-slither-analyzer-0.6.12.drv' failed with exit code 1
error: build of '/nix/store/pzlr4rnqrkq3g0ndjnz1d295sc2zimc0-python3.8-slither-analyzer-0.6.12.drv' failed
nix-env --show-trace -f "$nixpkgs" -iA slither-analyzer  0.72s user 0.14s system 21% cpu 4.098 total
```
