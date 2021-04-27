From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyu2f: 0.1.4 -> 0.1.5a
Date: Tue, 27 Apr 2021 18:02:26 +0000
Message-ID: <120904.c827803527@nixpkgs.nixlore.dev>
In-Reply-To: <120904@nixpkgs.nixlore.dev>
References: <120904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120904#issuecomment-827803527
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120904` at 0404e506 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyu2f
- python39Packages.pyu2f

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pyu2f/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage,
  |   ^
```
--------

Result of `nixpkgs-review pr 120904` at 0404e506 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyu2f
- python39Packages.pyu2f

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pyu2f/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage,
  |   ^
```
