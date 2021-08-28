From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf: 3.9 -> 3.10.1
Date: Sat, 28 Aug 2021 12:51:26 +0000
Message-ID: <136027.c907622342@nixpkgs.nixlore.dev>
In-Reply-To: <136027@nixpkgs.nixlore.dev>
References: <136027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136027#issuecomment-907622342
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136027` at d1dae1af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook

  8 packages skipped due to time constraints:

- linuxPackages-libre.bcc
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_4_4.bcc
- linuxPackages_4_9.bcc
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.oci-seccomp-bpf-hook

  19 packages built successfully:

- iperf (iperf3)
- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_4_14.bcc
- linuxPackages_4_14_hardened.bcc
- linuxPackages_4_19.bcc
- linuxPackages_4_19_hardened.bcc
- linuxPackages_hardened.bcc (linuxPackages_5_10_hardened.bcc)
- linuxPackages_hardened.oci-seccomp-bpf-hook (linuxPackages_5_10_hardened.oci-seccomp-bpf-hook)
- linuxPackages_5_13.bcc (linuxPackages_latest.bcc)
- linuxPackages_5_13.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.bcc
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_5_4_hardened.bcc
- linuxPackages_5_4_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.bcc
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_zen.bcc
- linuxPackages_zen.oci-seccomp-bpf-hook

--------

Result of `nixpkgs-review pr 136027` at d1dae1af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace

  25 packages skipped due to time constraints:

- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages_4_14.bpftrace
- linuxPackages_4_14_hardened.bpftrace
- linuxPackages_4_19.bpftrace
- linuxPackages_4_19_hardened.bcc
- linuxPackages_4_19_hardened.bpftrace
- linuxPackages_4_4.bpftrace
- ...

  21 packages built successfully:

- iperf (iperf3)
- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_4_14.bcc
- linuxPackages_4_14_hardened.bcc
- linuxPackages_4_19.bcc
- linuxPackages_4_4.bcc
- linuxPackages_hardened.bcc (linuxPackages_5_10_hardened.bcc)
- linuxPackages_hardened.oci-seccomp-bpf-hook (linuxPackages_5_10_hardened.oci-seccomp-bpf-hook)
- linuxPackages_5_13.bcc (linuxPackages_latest.bcc)
- linuxPackages_5_13.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.bcc
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_5_4_hardened.bcc
- linuxPackages_5_4_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.bcc
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_zen.bcc
- linuxPackages_zen.oci-seccomp-bpf-hook

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/iperf/3.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
