From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.19.0 -> 0.20.0
Date: Sat, 08 May 2021 22:09:20 +0000
Message-ID: <121996.r655025150@nixpkgs.nixlore.dev>
In-Reply-To: <121996@nixpkgs.nixlore.dev>
References: <121996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121996#pullrequestreview-655025150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/121996

10 packages marked as broken and skipped:
linuxPackages-libre.bcc linuxPackages-libre.bpftrace linuxPackages-libre.oci-seccomp-bpf-hook linuxPackages_hardkernel_4_14.bcc linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_latest.bcc linuxPackages_hardkernel_latest.bpftrace linuxPackages_latest-libre.bcc linuxPackages_latest-libre.bpftrace linuxPackages_latest-libre.oci-seccomp-bpf-hook

1 package failed to build:
linuxPackages_4_14.bpftrace

34 packages built:
linuxPackages.bcc linuxPackages.bpftrace linuxPackages.oci-seccomp-bpf-hook linuxPackages_4_14.bcc linuxPackages_4_19.bcc linuxPackages_4_19.bpftrace linuxPackages_4_4.bcc linuxPackages_4_4.bpftrace linuxPackages_4_9.bcc linuxPackages_4_9.bpftrace linuxPackages_5_11.bcc linuxPackages_5_11.bpftrace linuxPackages_5_11.oci-seccomp-bpf-hook linuxPackages_5_4.bcc linuxPackages_5_4.bpftrace linuxPackages_5_4.oci-seccomp-bpf-hook linuxPackages_hardened.bcc linuxPackages_hardened.bpftrace linuxPackages_hardened.oci-seccomp-bpf-hook linuxPackages_latest_hardened.bcc linuxPackages_latest_hardened.bpftrace linuxPackages_latest_hardened.oci-seccomp-bpf-hook linuxPackages_lqx.bcc linuxPackages_lqx.bpftrace linuxPackages_lqx.oci-seccomp-bpf-hook linuxPackages_testing_bcachefs.bcc linuxPackages_testing_bcachefs.bpftrace linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook linuxPackages_xanmod.bcc linuxPackages_xanmod.bpftrace linuxPackages_xanmod.oci-seccomp-bpf-hook linuxPackages_zen.bcc linuxPackages_zen.bpftrace linuxPackages_zen.oci-seccomp-bpf-hook
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
