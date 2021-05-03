From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiopg: init at 1.2.1
Date: Mon, 03 May 2021 13:52:21 +0000
Message-ID: <121593.c831273673@nixpkgs.nixlore.dev>
In-Reply-To: <121593@nixpkgs.nixlore.dev>
References: <121593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121593#issuecomment-831273673
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121593` at b34c9f65 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aiopg
- python39Packages.aiopg

  1 suggestion:

- warning: unused-argument

Unused argument: `sqlalchemy`.
Near pkgs/development/python-modules/aiopg/default.nix:7:3:
```
  |
7 | , sqlalchemy
  |   ^
```
--------

Result of `nixpkgs-review pr 121593` at 8b6686ec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aiopg
- python39Packages.aiopg
