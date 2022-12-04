From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bitstring: 3.1.9 -> 4.0.1
Date: Sun, 04 Dec 2022 19:37:50 +0000
Message-ID: <203309.c1336499581@nixpkgs.nixlore.dev>
In-Reply-To: <203309@nixpkgs.nixlore.dev>
References: <203309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203309#issuecomment-1336499581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203309` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- electrum-grs

  39 packages built:

- cantoolz
- chia
- electrum
- electrum-ltc
- esphome
- esptool
- esptool_3
- home-assistant-component-tests.lifx
- opsdroid
- pynitrokey
- python310Packages.ailment
- python310Packages.aiolifx
- python310Packages.aiolifx-connection
- python310Packages.aiolifx-effects
- python310Packages.aiolifx-themes
- python310Packages.angr
- python310Packages.angrcli
- python310Packages.angrop
- python310Packages.bitstring
- python310Packages.cle
- python310Packages.cypherpunkpay
- python310Packages.pysml
- python310Packages.pyvex
- python310Packages.spsdk
- python39Packages.ailment
- python39Packages.aiolifx
- python39Packages.aiolifx-connection
- python39Packages.aiolifx-effects
- python39Packages.aiolifx-themes
- python39Packages.angr
- python39Packages.angrcli
- python39Packages.angrop
- python39Packages.bitstring
- python39Packages.cle
- python39Packages.cypherpunkpay
- python39Packages.pysml
- python39Packages.pyvex
- python39Packages.spsdk
- resp-app

electrum-grs failure is unrelated:
```
ERROR: Could not find a version that satisfies the requirement protobuf<4,>=3.12 (from electrum-grs) (from versions: none)
ERROR: No matching distribution found for protobuf<4,>=3.12
```
