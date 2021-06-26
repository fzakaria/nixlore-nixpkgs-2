From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pufferpanel: init at 2.2.0
Date: Sat, 26 Jun 2021 22:02:42 +0000
Message-ID: <128243.c869066597@nixpkgs.nixlore.dev>
In-Reply-To: <128243@nixpkgs.nixlore.dev>
References: <128243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128243#issuecomment-869066597
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128243` at 7ee44ca4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pufferpanel

  3 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/pufferpanel/default.nix:7:3:
```
  |
7 | , stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/servers/pufferpanel/default.nix:6:3:
```
  |
6 | , pkgs
  |   ^
```
- warning: unused-argument

Unused argument: `nodejs`.
Near pkgs/servers/pufferpanel/default.nix:5:3:
```
  |
5 | , nodejs
  |   ^
```
--------

Result of `nixpkgs-review pr 128243` at 7ee44ca4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pufferpanel

  3 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/servers/pufferpanel/default.nix:6:3:
```
  |
6 | , pkgs
  |   ^
```
- warning: unused-argument

Unused argument: `nodejs`.
Near pkgs/servers/pufferpanel/default.nix:5:3:
```
  |
5 | , nodejs
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/pufferpanel/default.nix:7:3:
```
  |
7 | , stdenv
  |   ^
```
