From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemtap: 4.1 -> 4.5
Date: Thu, 13 May 2021 07:36:11 +0000
Message-ID: <114691.c840380237@nixpkgs.nixlore.dev>
In-Reply-To: <114691@nixpkgs.nixlore.dev>
References: <114691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114691#issuecomment-840380237
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114691` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages-libre.systemtap
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_4_14.systemtap
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.systemtap
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.bpftrace
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.systemtap

  5 packages failed to build:

- linuxPackages_4_14.perf
- linuxPackages_4_19.perf
- linuxPackages_4_4.perf
- linuxPackages_4_9.perf
- linuxPackages_hardkernel_4_14.perf (linuxPackages_hardkernel_latest.perf)

  53 packages built:

- cargo-flamegraph
- linuxPackages-libre.perf
- linuxPackages.bcc (linuxPackages_5_10.bcc ,linuxPackages_xen_dom0.bcc)
- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace ,linuxPackages_xen_dom0.bpftrace)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook ,linuxPackages_xen_dom0.oci-seccomp-bpf-hook)
- linuxPackages.perf (linuxPackages_5_10.perf ,linuxPackages_hardened.perf ,linuxPackages_xen_dom0.perf ,linuxPackages_xen_dom0_hardened.perf)
- linuxPackages.systemtap (linuxPackages_5_10.systemtap ,linuxPackages_xen_dom0.systemtap)
- linuxPackages_4_14.bcc
- linuxPackages_4_14.bpftrace
- linuxPackages_4_14.systemtap
- linuxPackages_4_19.bcc
- linuxPackages_4_19.bpftrace
- linuxPackages_4_19.systemtap
- linuxPackages_4_4.bcc
- linuxPackages_4_4.bpftrace
- linuxPackages_4_4.systemtap
- linuxPackages_4_9.bcc
- linuxPackages_4_9.bpftrace
- linuxPackages_4_9.systemtap
- linuxPackages_5_11.bcc (linuxPackages_latest.bcc ,linuxPackages_latest_xen_dom0.bcc)
- linuxPackages_5_11.bpftrace (linuxPackages_latest.bpftrace ,linuxPackages_latest_xen_dom0.bpftrace)
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook ,linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook)
- linuxPackages_5_11.perf (linuxPackages_latest.perf ,linuxPackages_latest_hardened.perf ,linuxPackages_latest_xen_dom0.perf ,linuxPackages_latest_xen_dom0_hardened.perf)
- linuxPackages_5_11.systemtap (linuxPackages_latest.systemtap ,linuxPackages_latest_xen_dom0.systemtap)
- linuxPackages_5_4.bcc
- linuxPackages_5_4.bpftrace
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_5_4.perf
- linuxPackages_5_4.systemtap
- linuxPackages_hardened.bcc (linuxPackages_xen_dom0_hardened.bcc)
- linuxPackages_hardened.bpftrace (linuxPackages_xen_dom0_hardened.bpftrace)
- linuxPackages_hardened.oci-seccomp-bpf-hook (linuxPackages_xen_dom0_hardened.oci-seccomp-bpf-hook)
- linuxPackages_hardened.systemtap (linuxPackages_xen_dom0_hardened.systemtap)
- linuxPackages_latest-libre.perf
- linuxPackages_latest_hardened.bcc (linuxPackages_latest_xen_dom0_hardened.bcc)
- linuxPackages_latest_hardened.bpftrace (linuxPackages_latest_xen_dom0_hardened.bpftrace)
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook (linuxPackages_latest_xen_dom0_hardened.oci-seccomp-bpf-hook)
- linuxPackages_latest_hardened.systemtap (linuxPackages_latest_xen_dom0_hardened.systemtap)
- linuxPackages_lqx.bcc
- linuxPackages_lqx.bpftrace
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_lqx.perf
- linuxPackages_lqx.systemtap
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.bpftrace
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.perf
- linuxPackages_testing_bcachefs.systemtap
- linuxPackages_zen.bcc
- linuxPackages_zen.bpftrace
- linuxPackages_zen.oci-seccomp-bpf-hook
- linuxPackages_zen.perf
- linuxPackages_zen.systemtap
