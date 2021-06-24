From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod: match features on homepage
Date: Thu, 24 Jun 2021 20:49:07 +0000
Message-ID: <128007.c867941901@nixpkgs.nixlore.dev>
In-Reply-To: <128007@nixpkgs.nixlore.dev>
References: <128007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128007#issuecomment-867941901
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128007` at 167fde46 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  42 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/8c3d4f3a334740f7dd44a532baeaef93>
- linuxPackages_xanmod.akvcam <https://gist.github.com/91b911274a1a9e38fa6e3c58eb6c56f0>
- linuxPackages_xanmod.anbox <https://gist.github.com/dbb7f1b9e88acd8f310c4ebebe676132>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/b0b21d9279cafdcc2fca057322e59fe6>
- linuxPackages_xanmod.bcc <https://gist.github.com/390127a110134ec7cc24397ac83902c3>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/c0d2845aeb112f6b7caf73d9a6515486>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/983783ce8d5f0f5716edcb4501c84d62>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/b1b3aa4a42df311fb4b9cdc3c7fcde0f>
- linuxPackages_xanmod.digimend <https://gist.github.com/099944500f960494c2df2dca3f8b30cb>
- linuxPackages_xanmod.ena <https://gist.github.com/c9acb80dbec7a1c26bec298bc8829344>
- linuxPackages_xanmod.evdi <https://gist.github.com/f1c5a491b3616ba579f0654bf71c60b1>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/53dad9773bb57930ab9c13dba3a4e162>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/a09fca9a39a2b9645e2b5a9968e3a887>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/5b4f40cef7ffdffcd5dc8084c9b994a5>
- linuxPackages_xanmod.jool <https://gist.github.com/a3def36c6300daa5ff7a66abea74094a>
- linux_xanmod <https://gist.github.com/7b55cd5206446cfefbf220f6faf9e04e> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/8906a36c892a19408e47b03872c73904>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/f61d10d956a1c2ac8b6cb289c71be8bf>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/f68ffff7c00f909d05a71746c20cac42>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/36c961b1bebaa682ea6c2922ade047e9>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/17a4e32eed8a4d27d32d3276d20c4159>
- linuxPackages_xanmod.netatop <https://gist.github.com/b1e32b1ed20d4f97603685c199ccaf6d>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/672c5cc9126d21633dcd5566c986865a>
- linuxPackages_xanmod.openrazer <https://gist.github.com/8b67374d3dc729e605ebe8bb86bfd88d>
- linuxPackages_xanmod.r8125 <https://gist.github.com/01e17091ce5406dea890d87bdce2b0c5>
- linuxPackages_xanmod.r8168 <https://gist.github.com/f94d0cf14a7301887273d0cb8c1bb623>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/31dba5029d476f5b1b0252a3fe90666f>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/4a6f8e96e7d47ba701bdedc2ade1486e>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/7497b1c0cec35036b6fbdedf6843ba3d>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/19d4bd4f297ca68b319e648a06bb6be4>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/e6fea800bb08bf374a5ce604099077bf>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/0ae651c94256c72363f1f4036c304613>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/3f5d59718705fbd0bd894849ebacac7d> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.sch_cake <https://gist.github.com/db53b48d41e6d7a9cf4f37b9b5aadfca>
- linuxPackages_xanmod.systemtap <https://gist.github.com/7a382cc10e6725ede189a37d682cf158>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/99e32710e8435ecde9e3e582b9985578>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/a0f646c68fb5080b5b53fb9cd93ab4cb>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/6f185ae69880962cd3ec66e4eb0cf1e9>
- linuxPackages_xanmod.vhba <https://gist.github.com/7a213227026afb78dcd1978dce8c44f7>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/17bab15ce22e4c23db1fb136368e8077>
- linuxPackages_xanmod.zfs <https://gist.github.com/5e00d09b334663ca73c78f6c93b6bde4> (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable <https://gist.github.com/0eb8b82789cfbf115696109790412d4a>

  3 packages skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods
- linuxPackages_xanmod.openafs (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
