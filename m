From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sfepy: 2019.4 -> 2020.4
Date: Fri, 26 Feb 2021 21:09:56 +0000
Message-ID: <114501.c786895559@nixpkgs.nixlore.dev>
In-Reply-To: <114501@nixpkgs.nixlore.dev>
References: <114501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114501#issuecomment-786895559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114501` at f7b2b081 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python37Packages.meshio <https://gist.github.com/cf8754f30c6d9fd6bf770888fe137b25>
- python38Packages.meshio <https://gist.github.com/c26874df6946a39921b74b9ba9ea2c94>
- python38Packages.sfepy <https://gist.github.com/06f7654e086846338ee705b202411952>
- python39Packages.meshio <https://gist.github.com/be2cb7943e85826938705896daf0d09d>
- python39Packages.sfepy <https://gist.github.com/4620f266d31436f6bf930c07e86eeede>

  11 packages built:

- python37Packages.dufte <https://gist.github.com/1677989f7c1161cf99ff4d7ca377e559>
- python37Packages.exdown <https://gist.github.com/5f5ce41ab24e80d7840e42d3fd8446e3>
- python37Packages.perfplot <https://gist.github.com/eb6193ab5ac61e32c2069061b75610a4>
- python37Packages.termplotlib <https://gist.github.com/1119594e3bf1ab6cdb4fec3302574047>
- python38Packages.dufte <https://gist.github.com/982b6dbf56d198f140e046294c1b0dbc>
- python38Packages.exdown <https://gist.github.com/620a30e9e74cc89ba1e5dccce9ce6900>
- python38Packages.perfplot <https://gist.github.com/31db82618ef9eb7714c40200e534fa16>
- python38Packages.termplotlib <https://gist.github.com/62ece5666603d4bd82c059d29de417c2>
- python39Packages.dufte <https://gist.github.com/96e5298881f15827be646959f73ef111>
- python39Packages.exdown <https://gist.github.com/79ed799e413ec01ef7ba8b24c178ff29>
- python39Packages.termplotlib <https://gist.github.com/e3310d2c256accda08964b61b60b3573>

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/meshio/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
