From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: package 2.02.x for musl
Date: Sun, 17 Oct 2021 15:25:36 +0000
Message-ID: <141995.c945144541@nixpkgs.nixlore.dev>
In-Reply-To: <141995@nixpkgs.nixlore.dev>
References: <141995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141995#issuecomment-945144541
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141995` at 2cc29125 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pyblock <https://gist.github.com/cacc422883980df7c812283b7d7d5957>
- python39Packages.pyblock <https://gist.github.com/8dd393f4150a52ce03a72ebd9fef5496>

  100 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- cantata
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- ...

  4 packages built successfully:

- dmraid
- lvm2-2_02
- lvm2-2_03
- lvm2_dmeventd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 141995` at 2cc29125 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  92 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- cantata
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- ...

  4 packages built successfully:

- dmraid
- lvm2-2_02
- lvm2-2_03
- lvm2_dmeventd
