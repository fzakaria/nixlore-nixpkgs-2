From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] libgrss: add patch for CVE-2016-20011
Date: Wed, 28 Jul 2021 18:22:36 +0000
Message-ID: <131847.c888523356@nixpkgs.nixlore.dev>
In-Reply-To: <131847@nixpkgs.nixlore.dev>
References: <131847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131847#issuecomment-888523356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131847` at e3ebd9cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/65c1069a62f9362ef486b60a3985318a>

  15 packages built successfully:

- dropbox-cli
- gnome-photos (gnome.gnome-photos)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- kgx
- libgrss
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131847` at e3ebd9cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/cae6ad04945339ebeaa4a3f374457458>

  14 packages built successfully:

- gnome-photos (gnome.gnome-photos)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- tracker-miners (gnome.tracker-miners)
- kgx
- libgrss
- pantheon.extra-elementary-contracts
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
