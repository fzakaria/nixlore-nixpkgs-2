From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typesystem: fix on python3.8 and python3.9
Date: Sat, 26 Dec 2020 21:24:28 +0000
Message-ID: <107659.c751397544@nixpkgs.nixlore.dev>
In-Reply-To: <107659@nixpkgs.nixlore.dev>
References: <107659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107659#issuecomment-751397544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107659` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.orm

  2 packages failed to build:

- python37Packages.orm
- python38Packages.orm

  3 packages built:

- python37Packages.typesystem
- python38Packages.typesystem
- python39Packages.typesystem
```
ERROR: Could not find a version that satisfies the requirement PyMySQL<=0.9.3,>=0.9 (from aiomysql)
ERROR: No matching distribution found for PyMySQL<=0.9.3,>=0.9
cannot build derivation '/nix/store/7r7728fr6pv0yvxg18prw0syj8a5k2q8-python3.8-databases-0.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ww60ghmwamkkmby2ndm0gfiq6vj2007p-python3.8-orm-0.1.5.drv': 1 dependencies couldn't be built
```
