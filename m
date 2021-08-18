From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.inform: 1.24 -> 1.25
Date: Wed, 18 Aug 2021 13:10:08 +0000
Message-ID: <134606.c901102361@nixpkgs.nixlore.dev>
In-Reply-To: <134606@nixpkgs.nixlore.dev>
References: <134606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134606#issuecomment-901102361
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134606` at adf30e1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.inform
- python38Packages.nestedtext
- python39Packages.inform
- python39Packages.nestedtext

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/inform/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 134606` at adf30e1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.inform
- python38Packages.nestedtext
- python39Packages.inform
- python39Packages.nestedtext

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/inform/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
