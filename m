From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pg8000: 1.19.0 -> 1.19.2
Date: Thu, 22 Apr 2021 06:54:06 +0000
Message-ID: <120152.c824589239@nixpkgs.nixlore.dev>
In-Reply-To: <120152@nixpkgs.nixlore.dev>
References: <120152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120152#issuecomment-824589239
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120152` at cfe1ac35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pg8000
- python38Packages.testing-postgresql
- python39Packages.pg8000
- python39Packages.testing-postgresql

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'scramp==1.3.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pg8000/default.nix:31:0:
```
   |
31 |     description = "Python driver for PostgreSQL";
   | ^
```
--------

Result of `nixpkgs-review pr 120152` at cfe1ac35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pg8000
- python38Packages.testing-postgresql
- python39Packages.pg8000
- python39Packages.testing-postgresql

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'scramp==1.3.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/pg8000/default.nix:31:0:
```
   |
31 |     description = "Python driver for PostgreSQL";
   | ^
```
