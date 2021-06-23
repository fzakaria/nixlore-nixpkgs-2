From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.scipy_1_4: drop
Date: Wed, 23 Jun 2021 15:37:48 +0000
Message-ID: <127910.c866945239@nixpkgs.nixlore.dev>
In-Reply-To: <127910@nixpkgs.nixlore.dev>
References: <127910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127910#issuecomment-866945239
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127910` at 48eb03aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nanovna-saver

  2 suggestions:

- warning: unused-argument

Unused argument: `mkDerivationWith`.
Near pkgs/applications/science/electronics/nanovna-saver/default.nix:1:8:
```
  |
1 | { lib, mkDerivationWith, wrapQtAppsHook, python3, fetchFromGitHub
  |        ^
```
- warning: unused-argument

Unused argument: `qtbase`.
Near pkgs/applications/science/electronics/nanovna-saver/default.nix:2:3:
```
  |
2 | , qtbase }:
  |   ^
```
--------

Result of `nixpkgs-review pr 127910` at cc2924ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nanovna-saver
