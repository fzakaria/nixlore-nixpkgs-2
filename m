From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fcitx5*: update fcitx5 and its addons
Date: Wed, 02 Jun 2021 13:24:03 +0000
Message-ID: <125374.c853024548@nixpkgs.nixlore.dev>
In-Reply-To: <125374@nixpkgs.nixlore.dev>
References: <125374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125374#issuecomment-853024548
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125374` at 24717ed9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- fcitx5
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-with-addons
- libime
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt ,plasma5Packages.fcitx5-qt)
- libsForQt512.fcitx5-qt
- libsForQt514.fcitx5-qt
- nixos-install-tools

--------

Result of `nixpkgs-review pr 125374` at 24717ed9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- fcitx5
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-with-addons
- libime
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt ,plasma5Packages.fcitx5-qt)
- libsForQt512.fcitx5-qt
- libsForQt514.fcitx5-qt
- nixos-install-tools

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/inputmethods/fcitx5/fcitx5-rime.nix:2:3:
```
  |
2 | , fetchurl
  |   ^
```
