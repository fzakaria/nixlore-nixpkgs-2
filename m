From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/inputmethods: replace name with pname&version
Date: Thu, 12 Aug 2021 20:14:04 +0000
Message-ID: <133648.c897937335@nixpkgs.nixlore.dev>
In-Reply-To: <133648@nixpkgs.nixlore.dev>
References: <133648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133648#issuecomment-897937335
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133648` at 8ded3090 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gcl_2_6_13_pre <https://gist.github.com/58379c987f8dc6c175100beab60128be>

  8 packages skipped due to time constraints:

- agda (agdaPackages.agda)
- agdaPackages.agda-categories
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.standard-library
- cask
- meli
- supercollider_scel

  47 packages built successfully:

- aerc
- afew
- alot (python39Packages.alot)
- anthy
- astroid
- auctex
- cflow
- cscope
- emacs (emacs27)
- fcitx-engines.anthy
- fcitx-engines.m17n
- fcitx5-m17n
- framac
- gcl
- haskellPackages.notmuch
- hime
- i3status-rust
- ibus-engines.anthy
- ibus-engines.m17n
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- idutils
- lieer
- m17n_db
- m17n_lib
- mlterm
- mu
- muchsync
- nabi
- neomutt
- notmuch
- notmuch-addrlookup
- octavePackages.miscellaneous
- octavePackages.vrml
- pycflow2dot
- pydb
- python38Packages.alot
- python38Packages.notmuch
- python38Packages.notmuch2
- python38Packages.pycflow2dot
- python39Packages.notmuch
- python39Packages.notmuch2
- python39Packages.pycflow2dot
- recutils
- rtags
- uim
- why3

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/nabi/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133648` at 8ded3090 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gcl <https://gist.github.com/3461ee1fa6a54a5e1ff4191226661b84>

  4 packages skipped due to time constraints:

- agdaPackages.agda-categories
- astroid
- i3status-rust
- meli

  45 packages built successfully:

- aerc
- afew
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.standard-library
- alot (python39Packages.alot)
- anthy
- auctex
- cask
- cflow
- cscope
- emacs (emacs27)
- fcitx-engines.anthy
- fcitx-engines.m17n
- fcitx5-m17n
- framac
- gcl_2_6_13_pre
- haskellPackages.notmuch
- hime
- ibus-engines.anthy
- ibus-engines.m17n
- idutils
- lieer
- m17n_db
- m17n_lib
- mlterm
- mu
- muchsync
- nabi
- neomutt
- notmuch
- notmuch-addrlookup
- pycflow2dot
- pydb
- python38Packages.alot
- python38Packages.notmuch
- python38Packages.notmuch2
- python38Packages.pycflow2dot
- python39Packages.notmuch
- python39Packages.notmuch2
- python39Packages.pycflow2dot
- recutils
- rtags
- uim
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
