From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Tue, 15 Dec 2020 11:05:43 +0000
Message-ID: <104658.c745218249@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-745218249
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to test it, it failed and thus I ran `nixpkgs-review pr 104658`
```
2 dependencies of derivation '/nix/store/k2sd9b7xcwlvpyn49qnqm47n2yzs9sx9-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/104658

1 package blacklisted:
tests.nixos-functions.nixos-test

2 packages failed to build:
fcitx5-configtool fcitx5-with-addons

12 packages built:
fcitx5 fcitx5-chinese-addons fcitx5-gtk fcitx5-lua fcitx5-rime fcitx5-table-extra fcitx5-table-other libime libsForQt5.fcitx5-qt libsForQt512.fcitx5-qt libsForQt514.fcitx5-qt xcb-imdkit
```
