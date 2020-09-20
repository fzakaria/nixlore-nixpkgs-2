From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Sun, 20 Sep 2020 22:26:05 +0000
Message-ID: <98151.r492227985@nixpkgs.nixlore.dev>
In-Reply-To: <98151@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#pullrequestreview-492227985
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/98151
5 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.bcc linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_latest.bcc linuxPackages_hardkernel_latest.bpftrace python27Packages.junos-eznc

3 packages failed to build:
python37Packages.WSME python38Packages.WSME terraform-compliance

81 packages built:
ansible ansible-lint ansible_2_8 ansible_2_9 dnsrecon kargo linuxPackages-libre.bcc linuxPackages-libre.bpftrace linuxPackages-libre.oci-seccomp-bpf-hook linuxPackages.bcc linuxPackages.bpftrace linuxPackages.oci-seccomp-bpf-hook linuxPackages_4_14.bcc linuxPackages_4_14.bpftrace linuxPackages_4_19.bcc linuxPackages_4_19.bpftrace linuxPackages_4_4.bcc linuxPackages_4_4.bpftrace linuxPackages_4_9.bcc linuxPackages_4_9.bpftrace linuxPackages_5_7.bcc linuxPackages_5_7.bpftrace linuxPackages_5_7.oci-seccomp-bpf-hook linuxPackages_5_8.bcc linuxPackages_5_8.bpftrace linuxPackages_5_8.oci-seccomp-bpf-hook linuxPackages_hardened.bcc linuxPackages_hardened.bpftrace linuxPackages_hardened.oci-seccomp-bpf-hook linuxPackages_latest-libre.bcc linuxPackages_latest-libre.bpftrace linuxPackages_latest-libre.oci-seccomp-bpf-hook linuxPackages_latest_hardened.bcc linuxPackages_latest_hardened.bpftrace linuxPackages_latest_hardened.oci-seccomp-bpf-hook linuxPackages_latest_xen_dom0.bcc linuxPackages_latest_xen_dom0.bpftrace linuxPackages_latest_xen_dom0.oci-seccomp-bpf-hook linuxPackages_latest_xen_dom0_hardened.bcc linuxPackages_latest_xen_dom0_hardened.bpftrace linuxPackages_latest_xen_dom0_hardened.oci-seccomp-bpf-hook linuxPackages_testing_bcachefs.bcc linuxPackages_testing_bcachefs.bpftrace linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook linuxPackages_xen_dom0.bcc linuxPackages_xen_dom0.bpftrace linuxPackages_xen_dom0.oci-seccomp-bpf-hook linuxPackages_xen_dom0_hardened.bcc linuxPackages_xen_dom0_hardened.bpftrace linuxPackages_xen_dom0_hardened.oci-seccomp-bpf-hook linuxPackages_zen.bcc linuxPackages_zen.bpftrace linuxPackages_zen.oci-seccomp-bpf-hook matrix-synapse octoprint python27Packages.ansible python27Packages.netaddr python27Packages.pyrad python27Packages.pytest-ansible python27Packages.wfuzz python37Packages.ansible python37Packages.ansible-kernel python37Packages.ansible-lint python37Packages.ansible-runner python37Packages.django-postgresql-netfields python37Packages.junos-eznc python37Packages.netaddr python37Packages.privacyidea python37Packages.pyrad python37Packages.pytest-ansible python37Packages.wfuzz python38Packages.ansible-kernel python38Packages.ansible-runner python38Packages.django-postgresql-netfields python38Packages.junos-eznc python38Packages.netaddr python38Packages.privacyidea python38Packages.pyrad python38Packages.pytest-ansible wfuzz theharvester
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
