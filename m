From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor: 2.0.16 -> 2.0.17, add multipage to extensions
Date: Tue, 01 Feb 2022 15:41:50 +0000
Message-ID: <156210.c1026984297@nixpkgs.nixlore.dev>
In-Reply-To: <156210@nixpkgs.nixlore.dev>
References: <156210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156210#issuecomment-1026984297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 156210` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

20 packages marked as broken and skipped:

- collectd
- collectd-data
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen
- xen
- xen-light
- xen-slim
- xenPackages.xen-light
- xenPackages.xen-slim
- xenPackages.xen-vanilla
- xenPackages.xen_4_10-light
- xenPackages.xen_4_10-slim
- xenPackages.xen_4_10-vanilla
- xen_4_10
- xen_4_10-light
- xen_4_10-slim

  1 package failed to build and are new build failure:

- oni2: log was empty

52 packages built:

- asciidoctor
- asciidoctor-with-extensions
- awesome (awesome-4-0)
- bat-extras.batgrep
- bluespec
- bpftrace (linuxKernel.packages.hardkernel_4_14.bpftrace ,linuxKernel.packages.linux_4_14.bpftrace ,linuxKernel.packages.linux_4_14_hardened.bpftrace ,linuxKernel.packages.linux_4_19.bpftrace ,linuxKernel.packages.linux_4_19_hardened.bpftrace ,linuxKernel.packages.linux_4_4.bpftrace ,linuxKernel.packages.linux_4_9.bpftrace ,linuxKernel.packages.linux_5_10.bpftrace ,linuxKernel.packages.linux_5_10_hardened.bpftrace ,linuxKernel.packages.linux_5_15.bpftrace ,linuxKernel.packages.linux_5_15_hardened.bpftrace ,linuxKernel.packages.linux_5_16.bpftrace ,linuxKernel.packages.linux_5_4.bpftrace ,linuxKernel.packages.linux_5_4_hardened.bpftrace ,linuxKernel.packages.linux_hardened.bpftrace ,linuxKernel.packages.linux_latest_libre.bpftrace ,linuxKernel.packages.linux_libre.bpftrace ,linuxKernel.packages.linux_lqx.bpftrace ,linuxKernel.packages.linux_testing_bcachefs.bpftrace ,linuxKernel.packages.linux_xanmod.bpftrace ,linuxKernel.packages.linux_zen.bpftrace ,linuxPackages-libre.bpftrace ,linuxPackages.bpftrace ,linuxPackages_4_14_hardened.bpftrace ,linuxPackages_4_19_hardened.bpftrace ,linuxPackages_5_10_hardened.bpftrace ,linuxPackages_5_15_hardened.bpftrace ,linuxPackages_5_4_hardened.bpftrace ,linuxPackages_hardened.bpftrace ,linuxPackages_hardkernel_latest.bpftrace ,linuxPackages_latest-libre.bpftrace ,linuxPackages_latest.bpftrace ,linuxPackages_lqx.bpftrace ,linuxPackages_testing_bcachefs.bpftrace ,linuxPackages_xanmod.bpftrace ,linuxPackages_zen.bpftrace)
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- code-server
- compactor
- credslayer
- drbd
- elixir_ls
- esh
- haka
- haskellPackages.neuron
- hfinger
- keepassxc
- mdcat
- neuron-notes
- newsboat
- nux
- ocf-resource-agents
- openvscode-server
- ostinato
- pistol
- plausible
- pleroma
- python310Packages.pyshark
- python39Packages.pyshark
- reposurgeon
- ripgrep
- ripgrep-all
- rnp
- spacevim
- stellar-core
- styx
- tapview
- termshark
- timewarrior
- vscode-extensions.asciidoctor.asciidoctor-vscode
- warzone2100
- webcat
- weechat
- weechat-unwrapped
- wifite2
- wireshark (wireshark-qt)
- wireshark-cli
- wsjtx
- yosys-bluespec

---

oni2 fails because some gyp issue in nodePackages. Ignoring.
