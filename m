From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pg8000: 1.19.5 -> 1.20.0
Date: Wed, 07 Jul 2021 15:32:34 +0000
Message-ID: <129546.c875705362@nixpkgs.nixlore.dev>
In-Reply-To: <129546@nixpkgs.nixlore.dev>
References: <129546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129546#issuecomment-875705362
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129546` at 2e72f5e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pg8000
- python38Packages.testing-postgresql
- python39Packages.pg8000
- python39Packages.testing-postgresql

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'scramp==1.4.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pg8000/default.nix:34:0:
```
   |
34 |     description = "Python driver for PostgreSQL";
   | ^
```
--------

Result of `nixpkgs-review pr 129546` at 2e72f5e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pg8000
- python38Packages.testing-postgresql
- python39Packages.pg8000
- python39Packages.testing-postgresql

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'scramp==1.4.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pg8000/default.nix:34:0:
```
   |
34 |     description = "Python driver for PostgreSQL";
   | ^
```
