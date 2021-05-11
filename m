From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-tools: 1.0.20210315 -> 1.0.20210424, linuxPackages.wireguard: 1.0.20210219 -> 1.0.20210424
Date: Tue, 11 May 2021 23:16:28 +0000
Message-ID: <122638.c839272056@nixpkgs.nixlore.dev>
In-Reply-To: <122638@nixpkgs.nixlore.dev>
References: <122638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122638#issuecomment-839272056
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122638` at b5c423be run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.wireguard
- linuxPackages_hardkernel_latest.wireguard

  2 packages failed to build:

- linuxPackages_4_4.wireguard <https://gist.github.com/b383eaac748ffccac582424169a85b5f>
- linuxPackages_4_9.wireguard <https://gist.github.com/a3eedc396e9e14ba30ffcea8d6c01ba3>

  5 packages built successfully:

- linuxPackages_4_14.wireguard
- linuxPackages_4_19.wireguard
- linuxPackages_5_4.wireguard
- wg-bond
- wireguard-tools

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/wireguard/default.nix:37:35:
```
   |
37 |     inherit (wireguard-tools.meta) homepage license maintainers;
   |                                   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/wireguard-tools/default.nix:58:5:
```
   |
58 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122638` at b5c423be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.wireguard
- linuxPackages_hardkernel_latest.wireguard

  7 packages built successfully:

- linuxPackages_4_14.wireguard
- linuxPackages_4_19.wireguard
- linuxPackages_4_4.wireguard
- linuxPackages_4_9.wireguard
- linuxPackages_5_4.wireguard
- wg-bond
- wireguard-tools

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/wireguard-tools/default.nix:58:5:
```
   |
58 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/wireguard/default.nix:37:35:
```
   |
37 |     inherit (wireguard-tools.meta) homepage license maintainers;
   |                                   ^
```
