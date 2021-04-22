From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 1.9 -> 1.10
Date: Thu, 22 Apr 2021 18:15:21 +0000
Message-ID: <120244.c825077375@nixpkgs.nixlore.dev>
In-Reply-To: <120244@nixpkgs.nixlore.dev>
References: <120244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120244#issuecomment-825077375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120244` at ff41fb1d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rgp

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file '/nix/store/l9askq5998fyr1w10szk2xfpybhi4g4d-rgp-1.10/opt/rgp/scripts/RemoveSharedMemory.sh'
Near pkgs/development/tools/rgp/default.nix:79:0:
```
   |
79 |     description = "A tool from AMD that allows for deep inspection of GPU workloads";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/rgp/default.nix:59:3:
```
   |
59 |   installPhase = ''
   |   ^
```
