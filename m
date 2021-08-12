From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] fwupd: 1.5.7 -> 1.5.12
Date: Thu, 12 Aug 2021 00:12:24 +0000
Message-ID: <133524.c897245249@nixpkgs.nixlore.dev>
In-Reply-To: <133524@nixpkgs.nixlore.dev>
References: <133524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133524#issuecomment-897245249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133524` at 2f24078a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.discover <https://gist.github.com/8540a0231de2ba36c30903c75d07de4d>

  1 package skipped due to time constraints:

- libsForQt512.discover

  4 packages built successfully:

- fwupd
- gnome-firmware-updater
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- nixos-install-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133524` at 2f24078a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt514.discover <https://gist.github.com/6e2e7aa73bd1f9b3037f9b35a62d6328>

  1 package skipped due to time constraints:

- libsForQt512.discover

  5 packages built successfully:

- fwupd
- gnome-firmware-updater
- gnome.gnome-software
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- nixos-install-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
