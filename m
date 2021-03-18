From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdx-license-list-data: 3.11 -> 3.12
Date: Thu, 18 Mar 2021 14:22:35 +0000
Message-ID: <116729.c801969320@nixpkgs.nixlore.dev>
In-Reply-To: <116729@nixpkgs.nixlore.dev>
References: <116729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116729#issuecomment-801969320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116729` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- esphome
- platformio
- spdx-license-list-data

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
