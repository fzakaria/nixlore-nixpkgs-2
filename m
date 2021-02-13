From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skybellpy: init at 0.6.3
Date: Sat, 13 Feb 2021 11:05:45 +0000
Message-ID: <112991.c778600659@nixpkgs.nixlore.dev>
In-Reply-To: <112991@nixpkgs.nixlore.dev>
References: <112991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112991#issuecomment-778600659
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112991` at 6d78f158 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.skybellpy

  2 packages built:

- python37Packages.skybellpy <https://gist.github.com/c99c5d9c5b10aff7de43612f30fc06b2>
- python38Packages.skybellpy <https://gist.github.com/89d036e13b485d724f770997e28eab00>

  2 suggestions:

- warning: unused-argument

Unused argument: `asynctest`.
Near pkgs/development/python-modules/skybellpy/default.nix:2:3:
```
  |
2 | , asynctest
  |   ^
```
- warning: unused-argument

Unused argument: `pytest-mock`.
Near pkgs/development/python-modules/skybellpy/default.nix:7:3:
```
  |
7 | , pytest-mock
  |   ^
```
