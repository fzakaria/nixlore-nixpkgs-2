From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.19.0 -> 0.20.0
Date: Fri, 07 May 2021 12:46:09 +0000
Message-ID: <121996.c834346719@nixpkgs.nixlore.dev>
In-Reply-To: <121996@nixpkgs.nixlore.dev>
References: <121996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121996#issuecomment-834346719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121996` at 67e14069 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxPackages-libre.bcc
- linuxPackages-libre.bpftrace
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.bpftrace
- linuxPackages_latest-libre.oci-seccomp-bpf-hook

  22 packages skipped due to time constraints:

- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_4_14.bpftrace
- linuxPackages_4_19.bpftrace
- linuxPackages_4_4.bpftrace
- linuxPackages_4_9.bpftrace
- linuxPackages_5_11.bpftrace (linuxPackages_latest.bpftrace)
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.bpftrace
- linuxPackages_5_4.oci-seccomp-bpf-hook
- ...

  13 packages built successfully:

- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages_4_14.bcc
- linuxPackages_4_19.bcc
- linuxPackages_4_4.bcc
- linuxPackages_4_9.bcc
- linuxPackages_5_11.bcc (linuxPackages_latest.bcc)
- linuxPackages_5_4.bcc
- linuxPackages_hardened.bcc
- linuxPackages_latest_hardened.bcc
- linuxPackages_lqx.bcc
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_xanmod.bcc
- linuxPackages_zen.bcc

  260 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/virtiostat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/softirqs'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/cachetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/bpflist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/funclatency'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/xnbzfgh65430md8gz21kln0lw0dajmj1-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/3kfdmj61kkvpqq2dc01frv96vrbyhmf4-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/j7ix0s322qmhsmi0kkzxcczfa3l2309l-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/mysqld_qslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/btrfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/xfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/64in58045k89n4mjpv7nrqkxhwjg5d4w-bcc-0.20.0/share/bcc/tools/dcsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/tplist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/diry00nim1r28lq4bbwnlilrf2m0v70p-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/runqslower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/mdflush'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/drsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/hhirhmxifmd9pxf0ig561iv4xqnq105r-bcc-0.20.0/share/bcc/tools/solisten'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/qaa8026xz79ilp5gx3h7b34x8205fwrl-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/fm5hmnass5s3gp6dh1l99i71q0kvrbc0-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/1gqk66kc6mq0nc9d5lb5z3s2ssnlkik3-bcc-0.20.0/share/bcc/tools/swapin'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/9d8dc1hrvai4x9xlpnc8lrf1p61yw2pc-bcc-0.20.0/share/bcc/tools/reset-trace'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/wrqc9m2qk129byn8w21hkmqs2bjn2nwi-bcc-0.20.0/share/bcc/tools/vfscount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/7af6hhhqfi372pyhpvq4fsx158dnamvl-bcc-0.20.0/share/bcc/tools/ext4dist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ijvhrz09bi5fn817rnajbhr40ms1nwkg-bcc-0.20.0/share/bcc/tools/tcpstates'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
--------

Result of `nixpkgs-review pr 121996` at 67e14069 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- linuxPackages-libre.bcc
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_latest-libre.bcc
- linuxPackages_latest-libre.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.oci-seccomp-bpf-hook

  1 package failed to build:

- linuxPackages_4_9.bcc <https://gist.github.com/56c79acf971b29d75c1c24fc45d7e242>

  1 package skipped due to time constraints:

- linuxPackages_4_4.bcc

  16 packages built successfully:

- linuxPackages.bcc (linuxPackages_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_4_14.bcc
- linuxPackages_4_19.bcc
- linuxPackages_5_11.bcc (linuxPackages_latest.bcc)
- linuxPackages_5_11.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.bcc
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.bcc
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.bcc
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.bcc
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_zen.bcc
- linuxPackages_zen.oci-seccomp-bpf-hook

  180 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/llcstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/tcpsynbl'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/shmsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/dirtop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/ext4slower'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/filetop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/nfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/tcpretrans'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/klockstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/killsnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/61h2463kbqyjhp02ld0x9k9dnpd2c9l7-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/65anfqy400c5a0mif6siya083in13in2-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/cpuunclaimed'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/readahead'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/a3zn5rq85ncx6nqw8hjvb1d697v5lhma-bcc-0.20.0/share/bcc/tools/cpudist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/5fkm40wfd3hx4ypq3bfz4ffk79ncqy75-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/zh9b095jizmb5590wsmv43vkvfn28h9p-bcc-0.20.0/share/bcc/tools/opensnoop'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/pidpersec'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/tcptracer'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/lcmgajfpx58jhscns31hfqkps4aknl5a-bcc-0.20.0/share/bcc/tools/funccount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/ql092cc8fn80691wzsppkynf3ghsyjdp-bcc-0.20.0/share/bcc/tools/dbstat'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/8jb4qbc03pkw47k92l49by1q4c1q1jni-bcc-0.20.0/share/bcc/tools/stackcount'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '$(dirname $0)/lib' doesn't match anything in file '/nix/store/cabaxbp12cqfnwbxdk2rfqj54vyi3dbq-bcc-0.20.0/share/bcc/tools/zfsdist'
Near pkgs/os-specific/linux/bcc/default.nix:76:0:
```
   |
76 |     description = "Dynamic Tracing Tools for Linux";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
