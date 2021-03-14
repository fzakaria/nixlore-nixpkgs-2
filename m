From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sun, 14 Mar 2021 09:11:34 +0000
Message-ID: <116292.c798873790@nixpkgs.nixlore.dev>
In-Reply-To: <116292@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#issuecomment-798873790
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116292` at 602d6d8e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxPackages-libre.rtlwifi_new
- linuxPackages-libre.rtw88
- linuxPackages_hardkernel_4_14.rtlwifi_new
- linuxPackages_hardkernel_4_14.rtw88
- linuxPackages_hardkernel_latest.rtlwifi_new
- linuxPackages_hardkernel_latest.rtw88
- linuxPackages_latest-libre.rtlwifi_new
- linuxPackages_latest-libre.rtw88
- linuxPackages_testing_bcachefs.rtlwifi_new
- linuxPackages_testing_bcachefs.rtw88

  10 packages built successfully:

- linuxPackages.rtw88 <https://gist.github.com/5413d949cb4e25ecd54a1476e2c78a91> (linuxPackages.rtlwifi_new ,linuxPackages_5_4.rtlwifi_new ,linuxPackages_5_4.rtw88 ,linuxPackages_xen_dom0.rtlwifi_new ,linuxPackages_xen_dom0.rtw88)
- linuxPackages_4_14.rtw88 <https://gist.github.com/c777c6c6853a47f3d6015ac92e3d4f59> (linuxPackages_4_14.rtlwifi_new)
- linuxPackages_4_19.rtw88 <https://gist.github.com/9d217b337c23bfe564c6272acd14a492> (linuxPackages_4_19.rtlwifi_new)
- linuxPackages_5_10.rtw88 <https://gist.github.com/b5ed230dac14196e8d0fee6ec8b11c3d> (linuxPackages_5_10.rtlwifi_new)
- linuxPackages_5_11.rtw88 <https://gist.github.com/7d0ff88f9084592ee046424cccb914ab> (linuxPackages_5_11.rtlwifi_new ,linuxPackages_latest.rtlwifi_new ,linuxPackages_latest.rtw88 ,linuxPackages_latest_xen_dom0.rtlwifi_new ,linuxPackages_latest_xen_dom0.rtw88)
- linuxPackages_hardened.rtw88 <https://gist.github.com/29c016b46753c605a258c088b84bc768> (linuxPackages_hardened.rtlwifi_new ,linuxPackages_xen_dom0_hardened.rtlwifi_new ,linuxPackages_xen_dom0_hardened.rtw88)
- linuxPackages_latest_hardened.rtw88 <https://gist.github.com/8d3bb67a0e87cfc23dc6124decfb5e9d> (linuxPackages_latest_hardened.rtlwifi_new ,linuxPackages_latest_xen_dom0_hardened.rtlwifi_new ,linuxPackages_latest_xen_dom0_hardened.rtw88)
- linuxPackages_lqx.rtw88 <https://gist.github.com/c2ff865676f1790fe2dbdf6a891ff2b3> (linuxPackages_lqx.rtlwifi_new)
- linuxPackages_zen.rtw88 <https://gist.github.com/61a629c007a9bf5c2bd8731fea386bb2> (linuxPackages_zen.rtlwifi_new)
- rtw88-firmware <https://gist.github.com/e54691ddd76e530f6a4fcb6a022a7d89> (rtlwifi_new-firmware)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtw88/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 116292` at 602d6d8e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.rtlwifi_new
- linuxPackages-libre.rtw88
- linuxPackages_hardkernel_4_14.rtlwifi_new
- linuxPackages_hardkernel_4_14.rtw88
- linuxPackages_hardkernel_latest.rtlwifi_new
- linuxPackages_hardkernel_latest.rtw88
- linuxPackages_latest-libre.rtlwifi_new
- linuxPackages_latest-libre.rtw88

  15 packages built successfully:

- linuxPackages.rtw88 <https://gist.github.com/52e98d7d82f53baf0631cd03c3d4d1af> (linuxPackages.rtlwifi_new ,linuxPackages_5_4.rtlwifi_new ,linuxPackages_5_4.rtw88)
- linuxPackages_4_14.rtw88 <https://gist.github.com/b4cc17c9c71303c7278b4fbf11ec2968> (linuxPackages_4_14.rtlwifi_new)
- linuxPackages_4_19.rtw88 <https://gist.github.com/e37d028d528b400f026efda7d141db61> (linuxPackages_4_19.rtlwifi_new)
- linuxPackages_5_10.rtw88 <https://gist.github.com/42eacf06975a2c63bb9345a25512e96d> (linuxPackages_5_10.rtlwifi_new)
- linuxPackages_5_11.rtw88 <https://gist.github.com/bc907cbdab01bd0d3ffc3a9e408d3c9e> (linuxPackages_5_11.rtlwifi_new ,linuxPackages_latest.rtlwifi_new ,linuxPackages_latest.rtw88)
- linuxPackages_hardened.rtw88 <https://gist.github.com/feb4b9dd0e7217aeed2e4de50d55afda> (linuxPackages_hardened.rtlwifi_new)
- linuxPackages_latest_hardened.rtw88 <https://gist.github.com/851651efd25818c65653aeff000ab553> (linuxPackages_latest_hardened.rtlwifi_new)
- linuxPackages_latest_xen_dom0.rtw88 <https://gist.github.com/d10205ee84dcba7057c3076a354ca4b1> (linuxPackages_latest_xen_dom0.rtlwifi_new)
- linuxPackages_latest_xen_dom0_hardened.rtw88 <https://gist.github.com/545a81488a658feaa1be6c9c58c40630> (linuxPackages_latest_xen_dom0_hardened.rtlwifi_new)
- linuxPackages_lqx.rtw88 <https://gist.github.com/6ebe259107549b35077ff9dac05e3ebe> (linuxPackages_lqx.rtlwifi_new)
- linuxPackages_testing_bcachefs.rtw88 <https://gist.github.com/218b47ae351fd31c263831587b3a26df> (linuxPackages_testing_bcachefs.rtlwifi_new)
- linuxPackages_xen_dom0.rtw88 <https://gist.github.com/a8b9fb059e1b972da397f301dc79488a> (linuxPackages_xen_dom0.rtlwifi_new)
- linuxPackages_xen_dom0_hardened.rtw88 <https://gist.github.com/da6a806a225aeb6c41463eed0bafcfcd> (linuxPackages_xen_dom0_hardened.rtlwifi_new)
- linuxPackages_zen.rtw88 <https://gist.github.com/e090aa6b8c436506f874be640f18b27c> (linuxPackages_zen.rtlwifi_new)
- rtw88-firmware <https://gist.github.com/b854906c1cc5e4875d31b60ce57cf31a> (rtlwifi_new-firmware)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/rtw88/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
