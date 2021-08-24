From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imake: do not skip Linux* vendor definitions
Date: Tue, 24 Aug 2021 16:14:04 +0000
Message-ID: <135414.c904781465@nixpkgs.nixlore.dev>
In-Reply-To: <135414@nixpkgs.nixlore.dev>
References: <135414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135414#issuecomment-904781465
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135414` at 480f0e34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spark

  3 packages failed to build:

- xcruiser <https://gist.github.com/5cb8201548466b49d4b9652664ab5b34>
- xvkbd <https://gist.github.com/d827def2c7f635496a4b723554a24c5c>
- xxkb <https://gist.github.com/2fa806bafbad6baee6727a18e71a47d5>

  52 packages skipped due to time constraints:

- R
- adapta-gtk-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- caffeine-ng
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- ...

  30 packages built successfully:

- Xaw3d
- cernlib
- gbsplay
- gv
- larswm
- lwm
- mlvwm
- nas
- nx-libs
- oneko
- tightvnc
- tkgate
- transfig
- vncrec
- x11_ssh_askpass
- x11docker
- x2goserver
- x2x
- xautolock
- xbrightness
- xearth
- xfig
- xlife
- xmountains
- xorg.imake
- xskat
- xsok
- xspim
- xxgdb
- xzoom

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
