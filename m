From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unvanquished: workaround NVidia proprietary driver bug
Date: Sat, 12 Jun 2021 07:25:25 +0000
Message-ID: <126647.c860014175@nixpkgs.nixlore.dev>
In-Reply-To: <126647@nixpkgs.nixlore.dev>
References: <126647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126647#issuecomment-860014175
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126647` at 1ab4bff5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- unvanquished

  2 suggestions:

- warning: unused-argument

Unused argument: `runCommandNoCC`.
Near pkgs/games/unvanquished/default.nix:2:3:
```
  |
2 | , runCommandNoCC, makeDesktopItem, copyDesktopItems, gcc, cmake, gmp
  |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/games/unvanquished/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchzip, fetchurl, fetchFromGitHub, buildFHSUserEnv
  |                          ^
```
