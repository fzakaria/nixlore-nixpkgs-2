From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.pyroute2: 0.5.18 -> 0.6.1
Date: Sun, 23 May 2021 00:18:36 +0000
Message-ID: <124079.c846480427@nixpkgs.nixlore.dev>
In-Reply-To: <124079@nixpkgs.nixlore.dev>
References: <124079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124079#issuecomment-846480427
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124079` at cce46ce0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  22 packages built successfully:

- python38Packages.aiodiscover
- python38Packages.mitogen
- python38Packages.pyroute2
- python38Packages.pyroute2-core
- python38Packages.pyroute2-ethtool
- python38Packages.pyroute2-ipdb
- python38Packages.pyroute2-ipset
- python38Packages.pyroute2-ndb
- python38Packages.pyroute2-nftables
- python38Packages.pyroute2-nslink
- python38Packages.pyroute2-protocols
- python39Packages.aiodiscover
- python39Packages.mitogen
- python39Packages.pyroute2
- python39Packages.pyroute2-core
- python39Packages.pyroute2-ethtool
- python39Packages.pyroute2-ipdb
- python39Packages.pyroute2-ipset
- python39Packages.pyroute2-ndb
- python39Packages.pyroute2-nftables
- python39Packages.pyroute2-nslink
- python39Packages.pyroute2-protocols

  1 suggestion:

- warning: unused-argument

Unused argument: `pyroute2-core`.
Near pkgs/development/python-modules/pyroute2-core/default.nix:4:3:
```
  |
4 | , pyroute2-core
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
