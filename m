From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: 2020-08-20 -> 2021-01-21
Date: Thu, 08 Apr 2021 10:27:11 +0000
Message-ID: <118792.c815647207@nixpkgs.nixlore.dev>
In-Reply-To: <118792@nixpkgs.nixlore.dev>
References: <118792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118792#issuecomment-815647207
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118792` at e8323955 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.rtl88x2bu
- linuxPackages_hardkernel_4_14.rtl88x2bu
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_latest-libre.rtl88x2bu
- linuxPackages_testing_bcachefs.rtl88x2bu
- linuxPackages_xanmod.rtl88x2bu

  2 packages failed to build:

- linuxPackages_4_4.rtl88x2bu <https://gist.github.com/1ebd92bed1fcf299b3abf2b7e806a90d>
- linuxPackages_4_9.rtl88x2bu <https://gist.github.com/b76e4dc3c4ab3de0a9dad675b31878a4>

  9 packages built successfully:

- linuxPackages.rtl88x2bu (linuxPackages_5_10.rtl88x2bu ,linuxPackages_xen_dom0.rtl88x2bu)
- linuxPackages_4_14.rtl88x2bu
- linuxPackages_4_19.rtl88x2bu
- linuxPackages_5_11.rtl88x2bu (linuxPackages_latest.rtl88x2bu ,linuxPackages_latest_xen_dom0.rtl88x2bu)
- linuxPackages_5_4.rtl88x2bu
- linuxPackages_hardened.rtl88x2bu (linuxPackages_xen_dom0_hardened.rtl88x2bu)
- linuxPackages_latest_hardened.rtl88x2bu (linuxPackages_latest_xen_dom0_hardened.rtl88x2bu)
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_zen.rtl88x2bu

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtl88x2bu/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118792` at e8323955 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl88x2bu
- linuxPackages_hardkernel_4_14.rtl88x2bu
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_latest-libre.rtl88x2bu

  1 package skipped due to time constraints:

- linuxPackages_xanmod.rtl88x2bu

  16 packages built successfully:

- linuxPackages.rtl88x2bu (linuxPackages_5_10.rtl88x2bu)
- linuxPackages_4_14.rtl88x2bu
- linuxPackages_4_19.rtl88x2bu
- linuxPackages_4_4.rtl88x2bu
- linuxPackages_4_9.rtl88x2bu
- linuxPackages_5_11.rtl88x2bu (linuxPackages_latest.rtl88x2bu)
- linuxPackages_5_4.rtl88x2bu
- linuxPackages_hardened.rtl88x2bu
- linuxPackages_latest_hardened.rtl88x2bu
- linuxPackages_latest_xen_dom0.rtl88x2bu
- linuxPackages_latest_xen_dom0_hardened.rtl88x2bu
- linuxPackages_lqx.rtl88x2bu
- linuxPackages_testing_bcachefs.rtl88x2bu
- linuxPackages_xen_dom0.rtl88x2bu
- linuxPackages_xen_dom0_hardened.rtl88x2bu
- linuxPackages_zen.rtl88x2bu

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtl88x2bu/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
