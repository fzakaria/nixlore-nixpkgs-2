From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] linuxPackages_5_4.wireguard: 1.0.20210424 -> 1.0.20210606
Date: Mon, 14 Jun 2021 12:32:58 +0000
Message-ID: <126827.c860647423@nixpkgs.nixlore.dev>
In-Reply-To: <126827@nixpkgs.nixlore.dev>
References: <126827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126827#issuecomment-860647423
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126827` at 3437fe77 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.wireguard
- linuxPackages_hardkernel_latest.wireguard

  5 packages built successfully:

- linuxPackages_4_14.wireguard
- linuxPackages_4_19.wireguard
- linuxPackages_4_4.wireguard
- linuxPackages_4_9.wireguard
- linuxPackages_5_4.wireguard

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/wireguard/default.nix:37:35:
```
   |
37 |     inherit (wireguard-tools.meta) homepage license maintainers;
   |                                   ^
```
--------

Result of `nixpkgs-review pr 126827` at 3437fe77 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.wireguard
- linuxPackages_hardkernel_latest.wireguard

  2 packages failed to build:

- linuxPackages_4_4.wireguard <https://gist.github.com/0b71a7c402fd7fac163dce5821754f90>
- linuxPackages_4_9.wireguard <https://gist.github.com/cb42692b5b2646f51db2f850192fc3e8>

  3 packages built successfully:

- linuxPackages_4_14.wireguard
- linuxPackages_4_19.wireguard
- linuxPackages_5_4.wireguard

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/wireguard/default.nix:37:35:
```
   |
37 |     inherit (wireguard-tools.meta) homepage license maintainers;
   |                                   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
