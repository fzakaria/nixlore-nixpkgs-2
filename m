From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05] fcitx5*: bump fcitx5 packages
Date: Wed, 09 Jun 2021 09:47:07 +0000
Message-ID: <126327.c857552585@nixpkgs.nixlore.dev>
In-Reply-To: <126327@nixpkgs.nixlore.dev>
References: <126327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126327#issuecomment-857552585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126327` at eed26e1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fcitx5-chinese-addons <https://gist.github.com/edff31c04e6ea9bf69470e31baf8a144>

  15 packages built successfully:

- fcitx5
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
- xcb-imdkit

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126327` at eed26e1d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fcitx5-chinese-addons <https://gist.github.com/ad33f56d464955ca975536b5b77ab6a0>

  15 packages built successfully:

- fcitx5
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
- xcb-imdkit

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
