From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorecollect: 1.0.3 -> 1.0.4
Date: Thu, 29 Apr 2021 07:32:17 +0000
Message-ID: <121126.c829006204@nixpkgs.nixlore.dev>
In-Reply-To: <121126@nixpkgs.nixlore.dev>
References: <121126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121126#issuecomment-829006204
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121126` at 97577960 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aiorecollect
- python39Packages.aiorecollect

  1 suggestion:

- warning: unused-argument

Unused argument: `async-timeout`.
Near pkgs/development/python-modules/aiorecollect/default.nix:4:3:
```
  |
4 | , async-timeout
  |   ^
```
--------

Result of `nixpkgs-review pr 121126` at c809b48b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aiorecollect
- python39Packages.aiorecollect
