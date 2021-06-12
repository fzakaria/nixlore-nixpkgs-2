From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 12:02:03 +0000
Message-ID: <126656.c860043921@nixpkgs.nixlore.dev>
In-Reply-To: <126656@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#issuecomment-860043921
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126656` at 0bda5136 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- linuxPackages.system76-power (linuxPackages-libre.system76-power ,linuxPackages_4_14.system76-power ,linuxPackages_4_19.system76-power ,linuxPackages_4_4.system76-power ,linuxPackages_4_9.system76-power ,linuxPackages_5_10.system76-power ,linuxPackages_5_12.system76-power ,linuxPackages_5_4.system76-power ,linuxPackages_hardened.system76-power ,linuxPackages_hardkernel_4_14.system76-power ,linuxPackages_hardkernel_latest.system76-power ,linuxPackages_latest-libre.system76-power ,linuxPackages_latest.system76-power ,linuxPackages_latest_hardened.system76-power ,linuxPackages_lqx.system76-power ,linuxPackages_testing_bcachefs.system76-power ,linuxPackages_xanmod.system76-power ,linuxPackages_zen.system76-power)
- nixos-install-tools

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/system76-power/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126656` at 69ee8461 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nixos-install-tools
