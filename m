From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.18.0 -> 0.19.0
Date: Sat, 20 Mar 2021 17:40:13 +0000
Message-ID: <117043.c803432154@nixpkgs.nixlore.dev>
In-Reply-To: <117043@nixpkgs.nixlore.dev>
References: <117043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117043#issuecomment-803432154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117043` at 95c922ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- linuxPackages-libre.bcc
- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages.oci-seccomp-bpf-hook
- linuxPackages_5_10.oci-seccomp-bpf-hook
- linuxPackages_5_11.oci-seccomp-bpf-hook
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_4_14.bcc
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_latest-libre.bcc
- ...

  1 package failed to build (new failures):

- linuxPackages_4_9.bcc <https://gist.github.com/ea3c9f4efe7afbed4937de1dbc7d97cc>

  1 package skipped due to time constraints:

- linuxPackages_4_4.bcc

  9 packages built successfully:

- linuxPackages.bcc <https://gist.github.com/6ba5ecaf030e88bb27c00906fb038ee8> (linuxPackages_5_4.bcc ,linuxPackages_xen_dom0.bcc)
- linuxPackages_4_14.bcc <https://gist.github.com/cabb0ba2389527cd8ed31349dd79161e>
- linuxPackages_4_19.bcc <https://gist.github.com/6f5bb3b7284240b1841d371a6b8a1990>
- linuxPackages_5_10.bcc <https://gist.github.com/96dec1ad842635788e44f3b813c9d96d>
- linuxPackages_5_11.bcc <https://gist.github.com/580263ee9c39fd2013ba4b6556c24e1d> (linuxPackages_latest.bcc ,linuxPackages_latest_xen_dom0.bcc)
- linuxPackages_hardened.bcc <https://gist.github.com/920e3699bfbc2bcc6cd2be7166565c76> (linuxPackages_xen_dom0_hardened.bcc)
- linuxPackages_latest_hardened.bcc <https://gist.github.com/31b95e9c73310ffb1b3cd265e543b632> (linuxPackages_latest_xen_dom0_hardened.bcc)
- linuxPackages_lqx.bcc <https://gist.github.com/e73392ac9e4d5b606af5375ec1268b33>
- linuxPackages_zen.bcc <https://gist.github.com/0fbb5214695353e8c1c341116a5f0373>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/os-specific/linux/bcc/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch
  |                          ^
```
--------

Result of `nixpkgs-review pr 117043` at 95c922ed run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  19 packages skipped due to time constraints:

- linuxPackages.bpftrace (linuxPackages_5_4.bpftrace)
- linuxPackages_4_14.bcc
- linuxPackages_4_14.bpftrace
- linuxPackages_4_19.bcc
- linuxPackages_4_19.bpftrace
- linuxPackages_4_4.bcc
- linuxPackages_4_4.bpftrace
- linuxPackages_4_9.bcc
- linuxPackages_4_9.bpftrace
- linuxPackages_5_10.bpftrace
- ...

  25 packages built successfully:

- linuxPackages.bcc <https://gist.github.com/0c3c6eed9202740bbf2696b726b82dcb> (linuxPackages_5_4.bcc)
- linuxPackages.oci-seccomp-bpf-hook <https://gist.github.com/1d671abc2e04354d57fac05e58351718> (linuxPackages_5_4.oci-seccomp-bpf-hook)
- linuxPackages_5_10.bcc <https://gist.github.com/5a2ea4012104fec488dbebbb031738e7>
- linuxPackages_5_10.oci-seccomp-bpf-hook <https://gist.github.com/ab4dfcf148d087f489b53315e8d6efe7>
- linuxPackages_5_11.bcc <https://gist.github.com/4d756c98c45eb352fc5f7aaabd828672> (linuxPackages_latest.bcc)
- linuxPackages_5_11.oci-seccomp-bpf-hook <https://gist.github.com/b3c58da40c265f4b39aac7c777087743> (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_hardened.bcc <https://gist.github.com/c54f559fc4853433f13bce550c80662b>
- linuxPackages_hardened.oci-seccomp-bpf-hook <https://gist.github.com/c4661977fcd342b6f9a217010c78046f>
- linuxPackages_latest_hardened.bcc <https://gist.github.com/77ad14c184a61f202a64ec3075c04985>
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook <https://gist.github.com/2b2a3cb4bdb241cf9cd0af6fb0694f16>
- linuxPackages_latest_xen_dom0.bcc <https://gist.github.com/c58265de2f16932fabe0d994f995ae04>
- linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook <https://gist.github.com/d5b5c4e2ad847ef6bf89b52d7d33e2f1>
- linuxPackages_latest_xen_dom0_hardened.bcc <https://gist.github.com/8c4cfb95c43615a3c98944cf8e7ca539>
- linuxPackages_latest_xen_dom0_hardened.oci-seccomp-bpf-hook <https://gist.github.com/6fc4e0358fc93f9cc58a800e47be758f>
- linuxPackages_lqx.bcc <https://gist.github.com/4943f8035758a6440f269fea04ce881d>
- linuxPackages_lqx.oci-seccomp-bpf-hook <https://gist.github.com/91896943c691412a827b917688e92076>
- linuxPackages_testing_bcachefs.bcc <https://gist.github.com/f900f6e8ef01d5c12aa37239f028d74b>
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook <https://gist.github.com/255dc3ca224a09ba8d1803b6d2a15a5d>
- linuxPackages_xen_dom0.bcc <https://gist.github.com/6d65394295a3977cc6e46d1d7ea51ef3>
- linuxPackages_xen_dom0.oci-seccomp-bpf-hook <https://gist.github.com/d7cc47a9d6cfc3de5b0d671954aeae95>
- linuxPackages_xen_dom0_hardened.bcc <https://gist.github.com/0752904e64be87553b50f9fe6ffe3341>
- linuxPackages_xen_dom0_hardened.oci-seccomp-bpf-hook <https://gist.github.com/ff143245a0516bdec672d2ed30457077>
- linuxPackages_zen.bcc <https://gist.github.com/bcb00e2f4485e87701d67e4ab790e222>
- linuxPackages_zen.bpftrace <https://gist.github.com/e142fbc7643e89faba9c3d1199238807>
- linuxPackages_zen.oci-seccomp-bpf-hook <https://gist.github.com/4bc05ba26c352ebf56ef1b28f083f821>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/os-specific/linux/bcc/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch
  |                          ^
```
