From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Mon, 11 Jan 2021 14:47:51 +0000
Message-ID: <109013.c757998334@nixpkgs.nixlore.dev>
In-Reply-To: <109013@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#issuecomment-757998334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.isgx
- linuxPackages_hardkernel_latest.isgx

  15 packages failed to build and are new build failures:

- linuxPackages-libre.isgx: log was empty
- linuxPackages_4_14.isgx: log was empty
- linuxPackages_4_19.isgx: log was empty
- linuxPackages_4_4.isgx: log was empty
- linuxPackages_4_9.isgx: log was empty
- linuxPackages_5_10.isgx: log https://termbin.com/kuny <https://termbin.com/kuny>
- (linuxPackages_latest.isgx): log was empty
- linuxPackages_5_9.isgx: log https://termbin.com/8elm <https://termbin.com/8elm>
- linuxPackages_latest-libre.isgx: log https://termbin.com/r0da <https://termbin.com/r0da>
- linuxPackages_latest_hardened.isgx: log https://termbin.com/9ph4 <https://termbin.com/9ph4>
- linuxPackages_latest_xen_dom0.isgx: log https://termbin.com/rzi8 <https://termbin.com/rzi8>
- linuxPackages_latest_xen_dom0_hardened.isgx: log https://termbin.com/7max <https://termbin.com/7max>
- linuxPackages_lqx.isgx: log https://termbin.com/ompo <https://termbin.com/ompo>
- linuxPackages_testing_bcachefs.isgx: log https://termbin.com/t0xj <https://termbin.com/t0xj>
- linuxPackages_zen.isgx: log https://termbin.com/n65s <https://termbin.com/n65s>

4 packages built:

- linuxPackages.isgx (linuxPackages_5_4.isgx)
- linuxPackages_hardened.isgx
- linuxPackages_xen_dom0.isgx
- linuxPackages_xen_dom0_hardened.isgx
