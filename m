From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemtap: 4.1 -> 4.5
Date: Sun, 08 Aug 2021 04:09:36 +0000
Message-ID: <114691.c894739902@nixpkgs.nixlore.dev>
In-Reply-To: <114691@nixpkgs.nixlore.dev>
References: <114691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114691#issuecomment-894739902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 114691` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

20 packages marked as broken and skipped:

- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages-libre.systemtap
- linuxPackages_4_14.perf
- linuxPackages_4_19.perf
- linuxPackages_4_4.perf
- linuxPackages_4_9.perf
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_4_14.perf
- linuxPackages_hardkernel_4_14.systemtap
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_hardkernel_latest.perf
- linuxPackages_hardkernel_latest.systemtap
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.bpftrace
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.systemtap

  1 package failed to build and already failed to build on hydra master:

- linuxPackages_xanmod.perf: log was empty

  4 packages failed to build and are new build failures:

- linuxPackages_xanmod.bcc: log was empty
- linuxPackages_xanmod.bpftrace: log was empty
- linuxPackages_xanmod.oci-seccomp-bpf-hook: log was empty
- linuxPackages_xanmod.systemtap: log was empty

58 packages built:

- cargo-flamegraph
- linuxPackages-libre.perf
- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages.perf (linuxPackages_5_10.perf ,linuxPackages_hardened.perf)
- linuxPackages.systemtap (linuxPackages_5_10.systemtap)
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
- linuxPackages_5_12.bcc
- linuxPackages_5_12.bpftrace
- linuxPackages_5_12.oci-seccomp-bpf-hook
- linuxPackages_5_12.perf (linuxPackages_latest_hardened.perf)
- linuxPackages_5_12.systemtap
- linuxPackages_5_13.bcc (linuxPackages_latest.bcc)
- linuxPackages_5_13.bpftrace (linuxPackages_latest.bpftrace)
- linuxPackages_5_13.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_13.perf (linuxPackages_latest.perf)
- linuxPackages_5_13.systemtap (linuxPackages_latest.systemtap)
- linuxPackages_5_4.bcc
- linuxPackages_5_4.bpftrace
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_5_4.perf
- linuxPackages_5_4.systemtap
- linuxPackages_hardened.bcc
- linuxPackages_hardened.bpftrace
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_hardened.systemtap
- linuxPackages_latest-libre.perf
- linuxPackages_latest_hardened.bcc
- linuxPackages_latest_hardened.bpftrace
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.systemtap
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
