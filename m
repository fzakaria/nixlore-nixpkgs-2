From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.hid-playstation: init at unstable-2021-02-25
Date: Tue, 16 Feb 2021 16:47:22 +0000
Message-ID: <113321.c779964912@nixpkgs.nixlore.dev>
In-Reply-To: <113321@nixpkgs.nixlore.dev>
References: <113321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113321#issuecomment-779964912
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113321` at a3ed3248 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linuxPackages_latest-libre.hid-playstation

  4 packages built:

- linuxPackages_5_10.hid-playstation <https://gist.github.com/e9718a93f0fdd26f2c5813c9033c297d> (linuxPackages_latest.hid-playstation ,linuxPackages_latest_xen_dom0.hid-playstation)
- linuxPackages_latest_hardened.hid-playstation <https://gist.github.com/77740576000e7091cdc578f10b366cbb> (linuxPackages_latest_xen_dom0_hardened.hid-playstation)
- linuxPackages_lqx.hid-playstation <https://gist.github.com/0803bfa31ec16f8a62d09a2b6ad7038b>
- linuxPackages_zen.hid-playstation <https://gist.github.com/cc88f07cbdbf6f2b96325793798c0abf>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/hid-playstation/default.nix:13:15:
```
   |
13 |   patches = [ "${src}/disable-ff-enabled-check.patch" ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/hid-playstation/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 113321` at a3ed3248 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linuxPackages_latest-libre.hid-playstation

  6 packages built:

- linuxPackages_5_10.hid-playstation <https://gist.github.com/79ca4f276bd3bd2c2471efcd206da1b9> (linuxPackages_latest.hid-playstation)
- linuxPackages_latest_hardened.hid-playstation <https://gist.github.com/93bedd040a2fc4db59086745de69d5d0>
- linuxPackages_latest_xen_dom0.hid-playstation <https://gist.github.com/ae8295348e071675e18a6ce6e4e2dd8b>
- linuxPackages_latest_xen_dom0_hardened.hid-playstation <https://gist.github.com/1fd3033e404c4cf3e26b8fc9ccd60a2e>
- linuxPackages_lqx.hid-playstation <https://gist.github.com/48164db09e58c9e10a10a05abd2b52fa>
- linuxPackages_zen.hid-playstation <https://gist.github.com/580c1945974c67f3ea704103378b7085>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/hid-playstation/default.nix:13:15:
```
   |
13 |   patches = [ "${src}/disable-ff-enabled-check.patch" ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/hid-playstation/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
