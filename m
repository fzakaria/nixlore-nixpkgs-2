From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xpadneo: 0.8.4 -> 0.9.1
Date: Mon, 05 Apr 2021 23:59:41 +0000
Message-ID: <118632.c813723797@nixpkgs.nixlore.dev>
In-Reply-To: <118632@nixpkgs.nixlore.dev>
References: <118632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118632#issuecomment-813723797
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118632` at a19d6e6d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.xpadneo
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_latest-libre.xpadneo
- linuxPackages_testing_bcachefs.xpadneo

  2 packages failed to build:

- linuxPackages_4_4.xpadneo <https://gist.github.com/e7c442ada489a3b9c7efc980100e0884>
- linuxPackages_4_9.xpadneo <https://gist.github.com/dec2be3fa7bd9a48cb3e7deb361e9078>

  9 packages built successfully:

- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo ,linuxPackages_xen_dom0.xpadneo)
- linuxPackages_4_14.xpadneo
- linuxPackages_4_19.xpadneo
- linuxPackages_5_11.xpadneo (linuxPackages_latest.xpadneo ,linuxPackages_latest_xen_dom0.xpadneo)
- linuxPackages_5_4.xpadneo
- linuxPackages_hardened.xpadneo (linuxPackages_xen_dom0_hardened.xpadneo)
- linuxPackages_latest_hardened.xpadneo (linuxPackages_latest_xen_dom0_hardened.xpadneo)
- linuxPackages_lqx.xpadneo
- linuxPackages_zen.xpadneo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118632` at a19d6e6d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.xpadneo
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_latest-libre.xpadneo

  16 packages built successfully:

- linuxPackages.xpadneo (linuxPackages_5_10.xpadneo)
- linuxPackages_4_14.xpadneo
- linuxPackages_4_19.xpadneo
- linuxPackages_4_4.xpadneo
- linuxPackages_4_9.xpadneo
- linuxPackages_5_11.xpadneo (linuxPackages_latest.xpadneo)
- linuxPackages_5_4.xpadneo
- linuxPackages_hardened.xpadneo
- linuxPackages_latest_hardened.xpadneo
- linuxPackages_latest_xen_dom0.xpadneo
- linuxPackages_latest_xen_dom0_hardened.xpadneo
- linuxPackages_lqx.xpadneo
- linuxPackages_testing_bcachefs.xpadneo
- linuxPackages_xen_dom0.xpadneo
- linuxPackages_xen_dom0_hardened.xpadneo
- linuxPackages_zen.xpadneo
