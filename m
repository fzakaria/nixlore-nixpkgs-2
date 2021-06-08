From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshfs: 3.7.1 -> 3.7.2
Date: Tue, 08 Jun 2021 12:46:57 +0000
Message-ID: <126202.c856735543@nixpkgs.nixlore.dev>
In-Reply-To: <126202@nixpkgs.nixlore.dev>
References: <126202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126202#issuecomment-856735543
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126202` at e1d814ab run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.kdeconnect-kde <https://gist.github.com/772b7bde7508becbe562f9c13b94e067>

  1 package skipped due to time constraints:

- libsForQt512.kdeconnect-kde

  7 packages built successfully:

- backintime (backintime-qt)
- backintime-common
- libsForQt5.kdeconnect-kde (libsForQt515.kdeconnect-kde ,plasma5Packages.kdeconnect-kde)
- rmount
- sshfs (sshfs-fuse)
- telepresence
- x2goserver

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126202` at e1d814ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.kdeconnect-kde <https://gist.github.com/d26e1f2096a2abc6b059cd4230a2adfc>

  1 package skipped due to time constraints:

- libsForQt512.kdeconnect-kde

  7 packages built successfully:

- backintime (backintime-qt)
- backintime-common
- libsForQt5.kdeconnect-kde (libsForQt515.kdeconnect-kde ,plasma5Packages.kdeconnect-kde)
- rmount
- sshfs (sshfs-fuse)
- telepresence
- x2goserver

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
