From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.vyper: 0.2.8 -> 0.2.10
Date: Wed, 17 Feb 2021 23:21:58 +0000
Message-ID: <113529.c780919379@nixpkgs.nixlore.dev>
In-Reply-To: <113529@nixpkgs.nixlore.dev>
References: <113529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113529#issuecomment-780919379
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113529` at b1b9b921 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python37Packages.vyper <https://gist.github.com/8b10e40c34dedb16378ce18e5388e06f>
- vyper <https://gist.github.com/a9b044c9ce2fabfa0159ad0c6d82dcb2> (python38Packages.vyper)

  2 suggestions:

- warning: unused-argument

Unused argument: `pytest_xdist`.
Near pkgs/development/compilers/vyper/default.nix:2:17:
```
  |
2 | , pycryptodome, pytest_xdist, pytestcov, recommonmark, semantic-version, sphinx
  |                 ^
```
- warning: unused-argument

Unused argument: `pytestcov`.
Near pkgs/development/compilers/vyper/default.nix:2:31:
```
  |
2 | , pycryptodome, pytest_xdist, pytestcov, recommonmark, semantic-version, sphinx
  |                               ^
```
