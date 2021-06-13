From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] dpdk-kmods: init at 2021-04-21
Date: Sun, 13 Jun 2021 17:28:33 +0000
Message-ID: <126738.c860244980@nixpkgs.nixlore.dev>
In-Reply-To: <126738@nixpkgs.nixlore.dev>
References: <126738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126738#issuecomment-860244980
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126738` at 21a1ba4f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.dpdk-kmods
- linuxPackages_hardkernel_latest.dpdk-kmods

  11 packages skipped due to time constraints:

- linuxPackages-libre.dpdk-kmods
- linuxPackages.dpdk-kmods (linuxPackages_5_10.dpdk-kmods)
- linuxPackages_4_14.dpdk-kmods
- linuxPackages_4_19.dpdk-kmods
- linuxPackages_4_4.dpdk-kmods
- linuxPackages_5_12.dpdk-kmods (linuxPackages_latest.dpdk-kmods)
- linuxPackages_5_4.dpdk-kmods
- linuxPackages_latest-libre.dpdk-kmods
- linuxPackages_latest_hardened.dpdk-kmods
- linuxPackages_xanmod.dpdk-kmods
- ...

  4 packages built successfully:

- linuxPackages_4_9.dpdk-kmods
- linuxPackages_hardened.dpdk-kmods
- linuxPackages_lqx.dpdk-kmods
- linuxPackages_testing_bcachefs.dpdk-kmods

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/dpdk-kmods/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 126738` at 21a1ba4f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.dpdk-kmods
- linuxPackages_hardkernel_latest.dpdk-kmods
- linuxPackages_testing_bcachefs.dpdk-kmods

  10 packages skipped due to time constraints:

- linuxPackages-libre.dpdk-kmods
- linuxPackages_4_19.dpdk-kmods
- linuxPackages_4_4.dpdk-kmods
- linuxPackages_4_9.dpdk-kmods
- linuxPackages_5_12.dpdk-kmods (linuxPackages_latest.dpdk-kmods)
- linuxPackages_5_4.dpdk-kmods
- linuxPackages_latest-libre.dpdk-kmods
- linuxPackages_lqx.dpdk-kmods
- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_zen.dpdk-kmods

  4 packages built successfully:

- linuxPackages.dpdk-kmods (linuxPackages_5_10.dpdk-kmods)
- linuxPackages_4_14.dpdk-kmods
- linuxPackages_hardened.dpdk-kmods
- linuxPackages_latest_hardened.dpdk-kmods

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/dpdk-kmods/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
