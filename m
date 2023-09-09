From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] envoy: 1.26.3 -> 1.26.4
Date: Sat, 09 Sep 2023 09:26:24 +0000
Message-ID: <253734.c1712467553@nixpkgs.nixlore.dev>
In-Reply-To: <253734@nixpkgs.nixlore.dev>
References: <253734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253734#issuecomment-1712467553
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd love if people could actually try building this on their systems before we merge, as I'm a little concerned that we may have introduced an unstable deps hash in https://github.com/NixOS/nixpkgs/pull/253329.

Just tried on my system and it looks like it is indeed the case:

```
error: hash mismatch in fixed-output derivation '/nix/store/7jv5ccs0qf38332ss958jwkgb74v4s33-envoy-1.26.4-deps.tar.gz.drv':
         specified: sha256-uKV6e/OX6/4uplg86QYm1faGCNP6dZrjV4TPCzGowA4=
            got:    sha256-FYcxh3hfBty7r0h6qSrw6XHEeG02FfG5LLbh0G4M0QE=
```
