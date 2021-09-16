From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.4.0 -> 0.5.0
Date: Thu, 16 Sep 2021 09:18:04 +0000
Message-ID: <138110.c920732562@nixpkgs.nixlore.dev>
In-Reply-To: <138110@nixpkgs.nixlore.dev>
References: <138110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138110#issuecomment-920732562
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138110` at f2673005 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.bcc
- linuxKernel.packages.hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace

  52 packages skipped due to time constraints:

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
- ...

  7 packages built successfully:

- dpdk
- knot-dns
- knot-resolver
- libbpf
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- spdk
