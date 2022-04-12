From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Tue, 12 Apr 2022 19:32:29 +0000
Message-ID: <151983.c1097133817@nixpkgs.nixlore.dev>
In-Reply-To: <151983@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#issuecomment-1097133817
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-env --option system aarch64-darwin -f /Users/connorbaker/.cache/nixpkgs-review/rev-23b08bae5c508f7625b737446b65a590a5a722c6/nixpkgs -qaP --xml --out-path --show-trace --meta
> 3180 packages updated:
> ```
> 
> I'm running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` right now to test on my M1. I'll post a log if it finishes before the heat-death of the universe.

It's still going...

```
[10/1468/2794 built (180 failed), 11711 copied (56661.8/56706.3 MiB), 20190.4 MiB DL] building librealsense-2.45.0 (buildPhase): ...
```
