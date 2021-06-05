From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] buildFhsUserenv: don't leak mounts to other processes
Date: Sat, 05 Jun 2021 17:19:57 +0000
Message-ID: <125814.c855269309@nixpkgs.nixlore.dev>
In-Reply-To: <125814@nixpkgs.nixlore.dev>
References: <125814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125814#issuecomment-855269309
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125814` at 1dfa9b73 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- quartus-prime-lite <https://gist.github.com/98169e6ec8f987cc4d9d44018f572bc1>

  2 packages skipped due to time constraints:

- houdini
- plex

  27 packages built successfully:

- appimage-run
- arduino-ci
- arduino-cli
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- clonehero
- conda
- dropbox
- dropbox-cli
- esphome
- fahclient
- flutter (flutterPackages.stable)
- hover
- left4gore-bin
- lightworks
- mate.caja-dropbox
- platformio
- shticker-book-unwritten
- sidequest
- vmware-horizon-client
- zulip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
