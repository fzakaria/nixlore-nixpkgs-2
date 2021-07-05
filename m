From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libusb1: 1.9.2 -> 1.9.3
Date: Mon, 05 Jul 2021 16:56:59 +0000
Message-ID: <129268.c874237303@nixpkgs.nixlore.dev>
In-Reply-To: <129268@nixpkgs.nixlore.dev>
References: <129268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129268#issuecomment-874237303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129268` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- glasgow: log was empty
- python39Packages.glasgow: log was empty

  1 package failed to build and are new build failure:

- (python38Packages.glasgow): log was empty

28 packages built:

- electron-cash
- electrum
- electrum-ltc
- home-assistant
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- libfx2 (python38Packages.fx2)
- nrfutil
- python38Packages.adb-homeassistant
- python38Packages.adb-shell
- python38Packages.androidtv
- python38Packages.firetv
- python38Packages.keepkey
- python38Packages.libusb1
- trezorctl (python38Packages.trezor)
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.adb-homeassistant
- python39Packages.adb-shell
- python39Packages.androidtv
- python39Packages.firetv
- python39Packages.fx2
- python39Packages.hwi
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.libusb1
- python39Packages.trezor
- python39Packages.trezor_agent
- steamcontroller

----

glasgow build failure is unrelated: ``ERROR: Could not find a version that satisfies the requirement Jinja2~=2.11 (from nmigen)``
