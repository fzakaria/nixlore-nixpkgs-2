From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.5 -> 5.12.6
Date: Sun, 23 May 2021 07:22:13 +0000
Message-ID: <124105.c846517238@nixpkgs.nixlore.dev>
In-Reply-To: <124105@nixpkgs.nixlore.dev>
References: <124105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124105#issuecomment-846517238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124105` at 8948ec5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages marked as broken and skipped:

- linuxPackages_xanmod.acpi_call
- linuxPackages_xanmod.akvcam
- linuxPackages_xanmod.anbox
- linuxPackages_xanmod.batman_adv
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.cryptodev
- linuxPackages_xanmod.ddcci-driver
- linuxPackages_xanmod.digimend
- linuxPackages_xanmod.dpdk
- ...

  1 package failed to build:

- linuxPackages_xanmod.perf <https://gist.github.com/c9763f919fac218ccd02a91d6cc397d6>

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
