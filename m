From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] More llvm fixes
Date: Sun, 09 May 2021 01:13:17 +0000
Message-ID: <122272.c835609995@nixpkgs.nixlore.dev>
In-Reply-To: <122272@nixpkgs.nixlore.dev>
References: <122272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122272#issuecomment-835609995
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
https://github.com/NixOS/nixpkgs/pull/122272

6 packages marked as broken and skipped:
linuxPackages-libre.bcc linuxPackages-libre.bpftrace linuxPackages-libre.oci-seccomp-bpf-hook linuxPackages_latest-libre.bcc linuxPackages_latest-libre.bpftrace linuxPackages_latest-libre.oci-seccomp-bpf-hook

2 packages failed to build:
intel-compute-runtime intel-graphics-compiler

51 packages built:
blender cling creduce cvise embree embree2 ispc linuxPackages.bcc linuxPackages.bpftrace linuxPackages.oci-seccomp-bpf-hook linuxPackages_4_14.bcc linuxPackages_4_14.bpftrace linuxPackages_4_19.bcc linuxPackages_4_19.bpftrace linuxPackages_4_4.bcc linuxPackages_4_4.bpftrace linuxPackages_4_9.bcc linuxPackages_4_9.bpftrace linuxPackages_5_11.bcc linuxPackages_5_11.bpftrace linuxPackages_5_11.oci-seccomp-bpf-hook linuxPackages_5_4.bcc linuxPackages_5_4.bpftrace linuxPackages_5_4.oci-seccomp-bpf-hook linuxPackages_hardened.bcc linuxPackages_hardened.bpftrace linuxPackages_hardened.oci-seccomp-bpf-hook linuxPackages_latest_hardened.bcc linuxPackages_latest_hardened.bpftrace linuxPackages_latest_hardened.oci-seccomp-bpf-hook linuxPackages_lqx.bcc linuxPackages_lqx.bpftrace linuxPackages_lqx.oci-seccomp-bpf-hook linuxPackages_testing_bcachefs.bcc linuxPackages_testing_bcachefs.bpftrace linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook linuxPackages_xanmod.bcc linuxPackages_xanmod.bpftrace linuxPackages_xanmod.oci-seccomp-bpf-hook linuxPackages_zen.bcc linuxPackages_zen.bpftrace linuxPackages_zen.oci-seccomp-bpf-hook luxcorerender opencl-clang openimagedenoise openimagedenoise_1_2_x river spirv-llvm-translator umr zig zls
```
cc @gloaming I tried to fix the intel stuff.... but their CMake files make me want to do mean things.... so I avoided them.
