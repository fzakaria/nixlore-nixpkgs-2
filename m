From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.howdoi: 2.0.16 -> 2.0.17
Date: Sat, 14 Aug 2021 20:57:39 +0000
Message-ID: <134044.c898957987@nixpkgs.nixlore.dev>
In-Reply-To: <134044@nixpkgs.nixlore.dev>
References: <134044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134044#issuecomment-898957987
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134044` at bddbeebf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.howdoi
- python39Packages.howdoi

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cachelib==0.1' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/howdoi/default.nix:38:0:
```
   |
38 |     description = "Instant coding answers via the command line";
   | ^
```
--------

Result of `nixpkgs-review pr 134044` at 914648f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.howdoi
- python39Packages.howdoi
