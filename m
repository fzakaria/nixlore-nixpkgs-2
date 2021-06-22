From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: 7.1.3 -> 8.0.0
Date: Tue, 22 Jun 2021 04:13:49 +0000
Message-ID: <127742.c865514029@nixpkgs.nixlore.dev>
In-Reply-To: <127742@nixpkgs.nixlore.dev>
References: <127742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127742#issuecomment-865514029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127742` at f02c5cb3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages failed to build:

- adlplug <https://gist.github.com/819a17044fd7a19122a12ab4fc0f87bd>
- fcitx5-gtk <https://gist.github.com/76c6692040b62dca5af227c957344f67>
- fcitx5-with-addons <https://gist.github.com/a196229190c3b7549ccb16856c3c7b76>
- nrfutil <https://gist.github.com/1231f4b7773a101cb31a83492a8ecf64>
- opnplug <https://gist.github.com/6125915d50bb994df84f741550f4aa35>
- pc-ble-driver <https://gist.github.com/9f036ca9e8395dd6c4a2ecf6530b707b>
- python38Packages.pc-ble-driver-py <https://gist.github.com/d77a8f5cfd84d4d01550a118c097b728>
- python38Packages.qiskit-aer <https://gist.github.com/6ffb8c2e4766651f4a0d34dd503fbd98>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/1df281d541ce4f28c78eedef32947d6e>
- python39Packages.qiskit <https://gist.github.com/fdd171228e3f51a021cd21bcfff2844a>
- python39Packages.qiskit-aer <https://gist.github.com/811b05f944d76fe198690b00a9e5bc38>
- python39Packages.qiskit-aqua <https://gist.github.com/829326a654db3748eb33d26085d3470e>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/da8fb0f785abb2a73d3444bd42e95c9e>
- python39Packages.qiskit-ignis <https://gist.github.com/200b55bc6b1e35e4e577d7f8ffbfb493>
- spdlog <https://gist.github.com/42b282a7e38c93dfbc61eefbe72fe497> (spdlog_1)
- yuzu-ea <https://gist.github.com/5dc35b9493d1ee9a6a2b37b1ffffc9f6>
- yuzu-mainline <https://gist.github.com/9e323234e24577be61aa57f69df4ff21>

  36 packages skipped due to time constraints:

- bareos
- bear
- ceph (ceph-dev)
- ceph-client
- far2l
- fcitx5-chinese-addons
- gerbera
- hal-hardware-analyzer
- kodi (kodiPackages.kodi)
- kodi-gbm
- ...

  12 packages built successfully:

- fcitx5
- fcitx5-configtool
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fmt (fmt_7)
- libime
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt ,plasma5Packages.fcitx5-qt)
- libsForQt514.fcitx5-qt

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/fmt/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, cmake
  |                                 ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
