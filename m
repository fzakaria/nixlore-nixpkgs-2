From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.13.7 -> 5.13.8
Date: Sat, 07 Aug 2021 18:44:25 +0000
Message-ID: <133030.c894692022@nixpkgs.nixlore.dev>
In-Reply-To: <133030@nixpkgs.nixlore.dev>
References: <133030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133030#issuecomment-894692022
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133030` at a80f274f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages failed to build:

- linuxPackages_xanmod.acpi_call <https://gist.github.com/1d68c02acc922adcd3ec6b10b960a6de>
- linuxPackages_xanmod.akvcam <https://gist.github.com/0ae096fde65e65e9a8263311237ab128>
- linuxPackages_xanmod.anbox <https://gist.github.com/d511be5e177e5d0f59ec9e217deb964a>
- linuxPackages_xanmod.apfs <https://gist.github.com/0eca16214cfaa1efb6f9fe9c2ccc9d28>
- linuxPackages_xanmod.batman_adv <https://gist.github.com/27cbeafa46ab2babd0df0d64405539f8>
- linuxPackages_xanmod.bcc <https://gist.github.com/60195318d1f9a27cc42873cd35f33775>
- linuxPackages_xanmod.can-isotp <https://gist.github.com/53596c79c95149f1502331c9e739787d>
- linuxPackages_xanmod.cryptodev <https://gist.github.com/42f33430f5e91dac6999fffd0f38011f>
- linuxPackages_xanmod.ddcci-driver <https://gist.github.com/0510a5a0e9ba36d52844649b43e2f486>
- linuxPackages_xanmod.digimend <https://gist.github.com/88001f9dd2274b3d1089db3b61029991>
- linuxPackages_xanmod.ena <https://gist.github.com/ea8f5b264e338952985200dea5071949>
- linuxPackages_xanmod.evdi <https://gist.github.com/7ade74cce5a7439616ee090146634507>
- linuxPackages_xanmod.fwts-efi-runtime <https://gist.github.com/f8e23c06918a12f2589f8092e7b26bc4>
- linuxPackages_xanmod.gcadapter-oc-kmod <https://gist.github.com/d553108a990e60645ebfde5d471a63b2>
- linuxPackages_xanmod.hid-nintendo <https://gist.github.com/dc1987c89b9e4de74cef42f8bb646c63>
- linuxPackages_xanmod.jool <https://gist.github.com/aabaca470bbb23b296d36445e6ba8dcc>
- linux_xanmod <https://gist.github.com/c5dcf04ac551bbe99b7e558b88ec76d9> (linuxPackages_xanmod.kernel)
- linuxPackages_xanmod.lttng-modules <https://gist.github.com/2543c2e526024b67be7d8c4b3c3c2334>
- linuxPackages_xanmod.mba6x_bl <https://gist.github.com/b174397d59bb11133dc2f4cf4effab2f>
- linuxPackages_xanmod.mbp2018-bridge-drv <https://gist.github.com/61f6d3222ecb18388a296b8cb7078dd5>
- linuxPackages_xanmod.mwprocapture <https://gist.github.com/74b061dab8366d8a4827fff97db6632c>
- linuxPackages_xanmod.mxu11x0 <https://gist.github.com/060db8f000a020a83dcd3b4521bc685b>
- linuxPackages_xanmod.netatop <https://gist.github.com/159c2079c34f10c853210ceaa6d109a8>
- linuxPackages_xanmod.oci-seccomp-bpf-hook <https://gist.github.com/e2866f7661ff9d12b6da02d3c589ee47>
- linuxPackages_xanmod.openafs <https://gist.github.com/34f3cd54487c48a3a49308feac119263> (linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openafs_1_9 <https://gist.github.com/d6552506ce2c59bd6cc8a437babf4e85>
- linuxPackages_xanmod.openrazer <https://gist.github.com/a44564ac317ec64a99a55a1c11909a7a>
- linuxPackages_xanmod.perf <https://gist.github.com/110cb61c644b52ba34f4556110d14c8f>
- linuxPackages_xanmod.r8125 <https://gist.github.com/3302e98f057b6dd1bacf75eb5c4db83b>
- linuxPackages_xanmod.r8168 <https://gist.github.com/3d87cddecd0226c871f4ee9a3c40fc45>
- linuxPackages_xanmod.rtl8192eu <https://gist.github.com/eef516624afe5d4a0a54250866839619>
- linuxPackages_xanmod.rtl8723bs <https://gist.github.com/f0890cc4c7485d1bd593a096016fb9d5>
- linuxPackages_xanmod.rtl8812au <https://gist.github.com/20ce86a491a93686f78e47e02372f477>
- linuxPackages_xanmod.rtl8821ce <https://gist.github.com/df2c2b18268224c552bfd0a68fdaefa0>
- linuxPackages_xanmod.rtl8821cu <https://gist.github.com/a5fb7154bdd0883832b4d2d12519f980>
- linuxPackages_xanmod.rtl88x2bu <https://gist.github.com/5cba60209775e1a5957a6f84c87143f9>
- linuxPackages_xanmod.rtw88 <https://gist.github.com/2b32d5946b03b5743be8d9539e7584b7> (linuxPackages_xanmod.rtlwifi_new)
- linuxPackages_xanmod.rtw89 <https://gist.github.com/47d92f28118c28538eeafe12cf21e6ad>
- linuxPackages_xanmod.sch_cake <https://gist.github.com/64ba6528b0a85f84f90cdcc5b51dfa8b>
- linuxPackages_xanmod.systemtap <https://gist.github.com/d77cd039de1cfc5bd160ca20effdf8ef>
- linuxPackages_xanmod.tuxedo-keyboard <https://gist.github.com/a89fcaa732ed85fcaede66f6e65aedd4>
- linuxPackages_xanmod.v4l2loopback <https://gist.github.com/f434c35edab58024d265cf73747f3c67>
- linuxPackages_xanmod.veikk-linux-driver <https://gist.github.com/55b240d69b49c00e01effa496b528114>
- linuxPackages_xanmod.vhba <https://gist.github.com/c204aba61c8ea7b8fab2c26dfa040738>
- linuxPackages_xanmod.xmm7360-pci <https://gist.github.com/b7ff6d2bdfa9443d75f26ce8a46e1a5c>
- linuxPackages_xanmod.xpadneo <https://gist.github.com/2f41a37616ead752fb7de42dc334165d>
- linuxPackages_xanmod.zfs <https://gist.github.com/1e0b5a27b747418e2142acd3ee0ae9a5> (linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod.dpdk-kmods

  4 packages built successfully:

- linuxPackages_xanmod.cpupower
- linuxPackages_xanmod.hyperv-daemons
- linuxPackages_xanmod.tmon
- linuxPackages_xanmod.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
