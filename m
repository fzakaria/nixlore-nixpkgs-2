From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fcitx5: 5.0.3 -> 5.0.4
Date: Sun, 17 Jan 2021 12:57:22 +0000
Message-ID: <109426.c761808258@nixpkgs.nixlore.dev>
In-Reply-To: <109426@nixpkgs.nixlore.dev>
References: <109426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109426#issuecomment-761808258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109426` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

14 packages built:

- fcitx5
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-lua
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-with-addons
- libime
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt)
- libsForQt512.fcitx5-qt
- libsForQt514.fcitx5-qt
- xcb-imdkit

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fcitx5-lua:

An avoidable string conversion got detected: `rev = "${version}";`
Please do not convert version to a string if you do not prepend a string like `v`.
