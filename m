From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorlog: 4.7.2 -> 4.8.0
Date: Mon, 22 Mar 2021 21:39:05 +0000
Message-ID: <117226.c804413537@nixpkgs.nixlore.dev>
In-Reply-To: <117226@nixpkgs.nixlore.dev>
References: <117226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117226#issuecomment-804413537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117226` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  2 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- rapid-photo-downloader: log was empty

  19 packages failed to build and are new build failures:

- cot: log was empty
- (python38Packages.cot): log was empty
- errbot: log was empty
- esphome: log was empty
- python38Packages.abodepy: log was empty
- python38Packages.clldutils: log was empty
- python38Packages.colorlog: plain log <https://termbin.com/gg3l>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/6a1e518df13a193da77bdeefca78a158/raw/index.html>
- python38Packages.dask-gateway-server: log was empty
- python38Packages.phonemizer: log was empty
- python38Packages.segments: log was empty
- python38Packages.skybellpy: log was empty
- python39Packages.abodepy: log was empty
- python39Packages.clldutils: log was empty
- python39Packages.colorlog: log was empty
- python39Packages.cot: log was empty
- python39Packages.dask-gateway-server: log was empty
- python39Packages.phonemizer: log was empty
- python39Packages.segments: log was empty
- python39Packages.skybellpy: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

esphome:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/tools/misc/esphome/default.nix:1:57:
```
  |
1 | { lib, python3, platformio, esptool, git, protobuf3_12, fetchpatch }:
  |                                                         ^
```
