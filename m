From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod-rt: init at 5.13.1
Date: Thu, 12 Aug 2021 14:13:14 +0000
Message-ID: <133511.c897674875@nixpkgs.nixlore.dev>
In-Reply-To: <133511@nixpkgs.nixlore.dev>
References: <133511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133511#issuecomment-897674875
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133511` at aa8f8c1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages failed to build:

- linuxPackages_xanmod_rt.acpi_call <https://gist.github.com/9882ec828c8fd47ea4e27778610f9c8a>
- linuxPackages_xanmod_rt.akvcam <https://gist.github.com/6544e472f4e884781cd32f31611c5ec9>
- linuxPackages_xanmod_rt.anbox <https://gist.github.com/6ab7d6df30948d4093d8d9db90950232>
- linuxPackages_xanmod_rt.apfs <https://gist.github.com/c7be764550710024cd3a8aea23d2fa1d>
- linuxPackages_xanmod_rt.batman_adv <https://gist.github.com/27ea4411deefcaab6971b36891e0edb7>
- linuxPackages_xanmod_rt.bcc <https://gist.github.com/8aeec8a8ac98308947ed3250abe30372>
- linuxPackages_xanmod_rt.can-isotp <https://gist.github.com/fb157fa786c53b1962b3548ae7650054>
- linuxPackages_xanmod_rt.cryptodev <https://gist.github.com/90b963e4082ef199e0eae4b4a9a09ea7>
- linuxPackages_xanmod_rt.ddcci-driver <https://gist.github.com/ccf37bbf3326d2b2143f78701a63ba26>
- linuxPackages_xanmod_rt.digimend <https://gist.github.com/111de1dd38cca34edc86225579049793>
- linuxPackages_xanmod_rt.ena <https://gist.github.com/ef99662a1cb349847884787df7290200>
- linuxPackages_xanmod_rt.evdi <https://gist.github.com/3f0da208a5899719b7ecd00b23449c49>
- linuxPackages_xanmod_rt.fwts-efi-runtime <https://gist.github.com/dc68f12e27daaf61efb561929074c344>
- linuxPackages_xanmod_rt.gcadapter-oc-kmod <https://gist.github.com/e60653d74362538e9309b1c46d15595d>
- linuxPackages_xanmod_rt.hid-nintendo <https://gist.github.com/2a9961b571a715758c3351e3df295e06>
- linuxPackages_xanmod_rt.jool <https://gist.github.com/3d3f93714edbd552fc6bce5d993063ba>
- linux_xanmod-rt <https://gist.github.com/47cbe84a941ce24d2b656258d476bb88> (linuxPackages_xanmod_rt.kernel)
- linuxPackages_xanmod_rt.lttng-modules <https://gist.github.com/0aeac79117bcb36d60e82dcc9638693d>
- linuxPackages_xanmod_rt.mba6x_bl <https://gist.github.com/8ec48a5b4a5db3fdd5b36d6907935b43>
- linuxPackages_xanmod_rt.mbp2018-bridge-drv <https://gist.github.com/f79d6cc8ee3b7b706b0ef4cb415c6ef2>
- linuxPackages_xanmod_rt.mwprocapture <https://gist.github.com/1e9f992aeca9b08b20c6be64e8de5a59>
- linuxPackages_xanmod_rt.mxu11x0 <https://gist.github.com/9fdca07edaf58432a15b8f4be483be9d>
- linuxPackages_xanmod_rt.netatop <https://gist.github.com/5ffe1eacb766769d53055fcffb8b21f6>
- linuxPackages_xanmod_rt.oci-seccomp-bpf-hook <https://gist.github.com/526e05511d47a978017e548bbbc1530f>
- linuxPackages_xanmod_rt.openafs <https://gist.github.com/beb66aeda4e162c795466d14f6a435cf> (linuxPackages_xanmod_rt.openafs_1_8)
- linuxPackages_xanmod_rt.openafs_1_9 <https://gist.github.com/b9221b39a6c22e27abab1ad8c4e603bd>
- linuxPackages_xanmod_rt.openrazer <https://gist.github.com/ecb8cbfec730f26354f49d254993bc6c>
- linuxPackages_xanmod_rt.perf <https://gist.github.com/5aacc812ca91900eae8843c2a1283210>
- linuxPackages_xanmod_rt.r8125 <https://gist.github.com/ad2821964bfa2a711e1612f028579c20>
- linuxPackages_xanmod_rt.r8168 <https://gist.github.com/86c7e8c8af3b48a7f0d13a67bf8d7d34>
- linuxPackages_xanmod_rt.rtl8192eu <https://gist.github.com/72ef68cbd56ca32a107f486756a3a2b1>
- linuxPackages_xanmod_rt.rtl8723bs <https://gist.github.com/daaa8315eb36a601f170d026b37bb3f2>
- linuxPackages_xanmod_rt.rtl8812au <https://gist.github.com/4fba0aff63580048d16b2a34cc03c281>
- linuxPackages_xanmod_rt.rtl8821ce <https://gist.github.com/9d726a3b9998fa1c89e7939837106224>
- linuxPackages_xanmod_rt.rtl8821cu <https://gist.github.com/b55225b1ee91ba01bfc4a97864d21f73>
- linuxPackages_xanmod_rt.rtl88x2bu <https://gist.github.com/2d80c34a9968ce772c51ce6cc7b95fcc>
- linuxPackages_xanmod_rt.rtw88 <https://gist.github.com/c1487d301caa6882213e8b2cfd2ee9e4> (linuxPackages_xanmod_rt.rtlwifi_new)
- linuxPackages_xanmod_rt.rtw89 <https://gist.github.com/fc4428f6b86c4cafb50fbca979e1e771>
- linuxPackages_xanmod_rt.sch_cake <https://gist.github.com/f5b3369d5ccbe59986eb745f6e67f3d9>
- linuxPackages_xanmod_rt.systemtap <https://gist.github.com/0444499175b87f52bd9482339bb40cb3>
- linuxPackages_xanmod_rt.tuxedo-keyboard <https://gist.github.com/1b7834efb64124fc65f1e78d04f156cb>
- linuxPackages_xanmod_rt.v4l2loopback <https://gist.github.com/48f79da81bcb9af7c2a83b34c705624d>
- linuxPackages_xanmod_rt.veikk-linux-driver <https://gist.github.com/65f236699939ec03bc95202373741067>
- linuxPackages_xanmod_rt.vhba <https://gist.github.com/867cbb229da6f575100e8017843b9f57>
- linuxPackages_xanmod_rt.xmm7360-pci <https://gist.github.com/5fe4f80e64036a76aafb2a76c8331409>
- linuxPackages_xanmod_rt.xpadneo <https://gist.github.com/89541d64a8afbc07e5662e5aaf75e62f>
- linuxPackages_xanmod_rt.zfs <https://gist.github.com/61119cfdd98a817e8eb037c62b917457> (linuxPackages_xanmod_rt.zfsStable ,linuxPackages_xanmod_rt.zfsUnstable)

  1 package skipped due to time constraints:

- linuxPackages_xanmod_rt.dpdk-kmods

  6 packages built successfully:

- linuxPackages_xanmod_rt.cpupower
- linuxPackages_xanmod_rt.hyperv-daemons
- linuxPackages_xanmod_rt.odp-dpdk
- linuxPackages_xanmod_rt.stdenv
- linuxPackages_xanmod_rt.tmon
- linuxPackages_xanmod_rt.usbip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
