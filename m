From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw89: unstable-2021-07-03 -> unstable-2021-10-21
Date: Fri, 29 Oct 2021 13:11:22 +0000
Message-ID: <143655.c954732440@nixpkgs.nixlore.dev>
In-Reply-To: <143655@nixpkgs.nixlore.dev>
References: <143655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143655#issuecomment-954732440
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_14.rtw89
- linuxKernel.packages.linux_4_14_hardened.rtw89
- linuxKernel.packages.linux_4_19.rtw89
- linuxKernel.packages.linux_4_19_hardened.rtw89
- linuxKernel.packages.linux_4_4.rtw89
- linuxKernel.packages.linux_4_9.rtw89
- linuxKernel.packages.linux_testing_bcachefs.rtw89

  2 packages failed to build:

- linuxKernel.packages.linux_hardened.rtw89 (linuxKernel.packages.linux_5_10_hardened.rtw89)
- linuxKernel.packages.linux_latest_libre.rtw89

  10 packages built:

- linuxKernel.packages.linux_5_10.rtw89
- linuxKernel.packages.linux_5_14.rtw89
- linuxKernel.packages.linux_5_14_hardened.rtw89
- linuxKernel.packages.linux_5_4.rtw89
- linuxKernel.packages.linux_5_4_hardened.rtw89
- linuxKernel.packages.linux_libre.rtw89
- linuxKernel.packages.linux_lqx.rtw89
- linuxKernel.packages.linux_xanmod.rtw89
- linuxKernel.packages.linux_zen.rtw89
- rtw89-firmware

The failing packages are already failing on master.
