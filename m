From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Load qemu profile for Hetzner VMs
Date: Thu, 27 Apr 2023 10:06:19 +0000
Message-ID: <227356.c1525353052@nixpkgs.nixlore.dev>
In-Reply-To: <227356@nixpkgs.nixlore.dev>
References: <227356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227356#issuecomment-1525353052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been resolved as of today. Restart your VMs in the control panel to benefit from this change.

```
# SYSTEMD_LOG_LEVEL=7 systemd-detect-virt
Found cgroup2 on /sys/fs/cgroup/, full unified hierarchy
Found container virtualization none.
Virtualization KVM found in DMI (/sys/class/dmi/id/board_vendor)
UML virtualization not found in /proc/cpuinfo.
Virtualization XEN not found, /proc/xen does not exist
No virtualization found in CPUID
Found VM virtualization kvm
kvm
