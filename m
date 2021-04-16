From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.11.14 -> 5.11.15
Date: Fri, 16 Apr 2021 19:16:08 +0000
Message-ID: <119650.c821509677@nixpkgs.nixlore.dev>
In-Reply-To: <119650@nixpkgs.nixlore.dev>
References: <119650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119650#issuecomment-821509677
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119650` at 5476e46e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

- linuxPackages_xanmod.perf <https://gist.github.com/14f7b7a759856d26103debf2dcb63038>

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/kernel/manual-config.nix:288:9:
```
    |
288 |         license = lib.licenses.gpl2;
    |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
