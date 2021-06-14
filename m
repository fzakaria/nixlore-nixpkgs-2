From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_4.wireguard: 1.0.20210424 -> 1.0.20210606
Date: Mon, 14 Jun 2021 01:34:34 +0000
Message-ID: <126789.c860312030@nixpkgs.nixlore.dev>
In-Reply-To: <126789@nixpkgs.nixlore.dev>
References: <126789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126789#issuecomment-860312030
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126789` at 96c89ab8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.wireguard
- linuxPackages_hardkernel_latest.wireguard

  2 packages failed to build:

- linuxPackages_4_4.wireguard <https://gist.github.com/e5a2d28c0fd0a0d5ae05afa67580c5d8>
- linuxPackages_4_9.wireguard <https://gist.github.com/cf3883df93f965ac4d6616bfb6129e64>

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

--------

Result of `nixpkgs-review pr 126789` at 96c89ab8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
