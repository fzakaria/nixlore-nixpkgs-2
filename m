From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] totem-pl-parser: support cross-compilation
Date: Sat, 17 Jul 2021 20:00:48 +0000
Message-ID: <130479.c881952656@nixpkgs.nixlore.dev>
In-Reply-To: <130479@nixpkgs.nixlore.dev>
References: <130479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130479#issuecomment-881952656
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130479` at eb7569e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages skipped due to time constraints:

- dropbox-cli
- empathy (gnome.empathy)
- gnome-photos (gnome.gnome-photos)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-documents
- ...

  4 packages built successfully:

- grilo (gnome.grilo)
- rhythmbox (gnome.rhythmbox)
- totem-pl-parser (gnome.totem-pl-parser)
- lollypop

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/totem-pl-parser/default.nix:30:5:
```
   |
30 |     license = licenses.lgpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 130479` at eb7569e7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/05d39ea85d3bbd57ce4d59cbfdeccf0d>

  24 packages built successfully:

- empathy (gnome.empathy)
- gnome-photos (gnome.gnome-photos)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- grilo (gnome.grilo)
- grilo-plugins (gnome.grilo-plugins)
- gnome.nautilus
- gnome.nautilus-python
- rhythmbox (gnome.rhythmbox)
- gnome.totem
- totem-pl-parser (gnome.totem-pl-parser)
- tracker-miners (gnome.tracker-miners)
- kgx
- lollypop
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
