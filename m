From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poppler-qt5: reduce the amount of patching done to `pyproject.toml`
Date: Sun, 27 Jun 2021 11:53:21 +0000
Message-ID: <128293.c869149134@nixpkgs.nixlore.dev>
In-Reply-To: <128293@nixpkgs.nixlore.dev>
References: <128293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128293#issuecomment-869149134
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128293` at 6c3c539c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- frescobaldi
- krop
- python38Packages.poppler-qt5
- python39Packages.poppler-qt5

  2 suggestions:

- warning: unused-argument

Unused argument: `pythonPackages`.
Near pkgs/development/python-modules/poppler-qt5/default.nix:6:3:
```
  |
6 | , pythonPackages
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/poppler-qt5/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 128293` at d3f5e322 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- frescobaldi
- krop
- python38Packages.poppler-qt5
- python39Packages.poppler-qt5
