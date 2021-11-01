From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.20.0 -> 0.22.0 (fixes compatibility with newer kernels)
Date: Mon, 01 Nov 2021 09:03:44 +0000
Message-ID: <139867.c956054274@nixpkgs.nixlore.dev>
In-Reply-To: <139867@nixpkgs.nixlore.dev>
References: <139867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139867#issuecomment-956054274
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139867` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.bcc
- linuxKernel.packages.hardkernel_4_14.bpftrace
- linuxKernel.packages.linux_5_13.bcc
- linuxKernel.packages.linux_5_13.bpftrace
- linuxKernel.packages.linux_5_13.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_5_13_hardened.bcc
- linuxKernel.packages.linux_5_13_hardened.bpftrace
- linuxKernel.packages.linux_5_13_hardened.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_testing_bcachefs.bcc
- linuxKernel.packages.linux_testing_bcachefs.bpftrace
- linuxKernel.packages.linux_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_5_13_hardened.bcc
- linuxPackages_5_13_hardened.bpftrace
- linuxPackages_5_13_hardened.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.bpftrace
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook

  6 packages failed to build:

- linuxPackages_hardened.bcc (linuxPackages_5_10_hardened.bcc)
- linuxPackages_hardened.bpftrace (linuxPackages_5_10_hardened.bpftrace)
- linuxPackages_hardened.oci-seccomp-bpf-hook (linuxPackages_5_10_hardened.oci-seccomp-bpf-hook)
- linuxPackages_latest-libre.bcc (linuxKernel.packages.linux_latest_libre.bcc)
- linuxPackages_latest-libre.bpftrace (linuxKernel.packages.linux_latest_libre.bpftrace)
- linuxPackages_latest-libre.oci-seccomp-bpf-hook (linuxKernel.packages.linux_latest_libre.oci-seccomp-bpf-hook)

  39 packages built:

- linuxKernel.packages.linux_4_14.bcc
- linuxKernel.packages.linux_4_14.bpftrace
- linuxPackages_4_14_hardened.bcc (linuxKernel.packages.linux_4_14_hardened.bcc)
- linuxPackages_4_14_hardened.bpftrace (linuxKernel.packages.linux_4_14_hardened.bpftrace)
- linuxKernel.packages.linux_4_19.bcc
- linuxKernel.packages.linux_4_19.bpftrace
- linuxPackages_4_19_hardened.bcc (linuxKernel.packages.linux_4_19_hardened.bcc)
- linuxPackages_4_19_hardened.bpftrace (linuxKernel.packages.linux_4_19_hardened.bpftrace)
- linuxKernel.packages.linux_4_4.bcc
- linuxKernel.packages.linux_4_4.bpftrace
- linuxKernel.packages.linux_4_9.bcc
- linuxKernel.packages.linux_4_9.bpftrace
- linuxPackages.bcc (linuxKernel.packages.linux_5_10.bcc)
- linuxPackages.bpftrace (linuxKernel.packages.linux_5_10.bpftrace)
- linuxPackages.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_10.oci-seccomp-bpf-hook)
- linuxPackages_latest.bcc (linuxKernel.packages.linux_5_14.bcc)
- linuxPackages_latest.bpftrace (linuxKernel.packages.linux_5_14.bpftrace)
- linuxPackages_latest.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_14.oci-seccomp-bpf-hook)
- linuxPackages_5_14_hardened.bcc (linuxKernel.packages.linux_5_14_hardened.bcc)
- linuxPackages_5_14_hardened.bpftrace (linuxKernel.packages.linux_5_14_hardened.bpftrace)
- linuxPackages_5_14_hardened.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_14_hardened.oci-seccomp-bpf-hook)
- linuxKernel.packages.linux_5_4.bcc
- linuxKernel.packages.linux_5_4.bpftrace
- linuxKernel.packages.linux_5_4.oci-seccomp-bpf-hook
- linuxPackages_5_4_hardened.bcc (linuxKernel.packages.linux_5_4_hardened.bcc)
- linuxPackages_5_4_hardened.bpftrace (linuxKernel.packages.linux_5_4_hardened.bpftrace)
- linuxPackages_5_4_hardened.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_4_hardened.oci-seccomp-bpf-hook)
- linuxPackages-libre.bcc (linuxKernel.packages.linux_libre.bcc)
- linuxPackages-libre.bpftrace (linuxKernel.packages.linux_libre.bpftrace)
- linuxPackages-libre.oci-seccomp-bpf-hook (linuxKernel.packages.linux_libre.oci-seccomp-bpf-hook)
- linuxPackages_lqx.bcc (linuxKernel.packages.linux_lqx.bcc)
- linuxPackages_lqx.bpftrace (linuxKernel.packages.linux_lqx.bpftrace)
- linuxPackages_lqx.oci-seccomp-bpf-hook (linuxKernel.packages.linux_lqx.oci-seccomp-bpf-hook)
- linuxPackages_xanmod.bcc (linuxKernel.packages.linux_xanmod.bcc)
- linuxPackages_xanmod.bpftrace (linuxKernel.packages.linux_xanmod.bpftrace)
- linuxPackages_xanmod.oci-seccomp-bpf-hook (linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook)
- linuxPackages_zen.bcc (linuxKernel.packages.linux_zen.bcc)
- linuxPackages_zen.bpftrace (linuxKernel.packages.linux_zen.bpftrace)
- linuxPackages_zen.oci-seccomp-bpf-hook (linuxKernel.packages.linux_zen.oci-seccomp-bpf-hook)
