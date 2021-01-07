From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.0 -> 2.0.1
Date: Thu, 07 Jan 2021 14:45:52 +0000
Message-ID: <108646.c756160023@nixpkgs.nixlore.dev>
In-Reply-To: <108646@nixpkgs.nixlore.dev>
References: <108646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108646#issuecomment-756160023
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing builds are broken in master:
```
12 packages failed to build:
gnome3.gnome-boxes libguestfs libvmi linuxPackages-libre.zfs nixops nixopsUnstable nixops_1_6_1 python37Packages.guestfs python38Packages.guestfs python39Packages.guestfs sambaFull vagrant

55 packages built:
ceph ceph-client collectd collectd-data docker-machine-kvm docker-machine-kvm2 easysnap grub2 grub2_efi grub2_pvgrub_image grub2_xen haskellPackages.libvirt-hs haskellPackages.libzfs libceph libvirt libvirt-glib libvirt_5_9_0 linuxPackages.zfs linuxPackages_4_14.zfs linuxPackages_4_19.zfs linuxPackages_4_4.zfs linuxPackages_4_9.zfs linuxPackages_5_10.zfs linuxPackages_5_9.zfs linuxPackages_hardened.zfs linuxPackages_latest-libre.zfs linuxPackages_latest_hardened.zfs linuxPackages_latest_xen_dom0.zfs linuxPackages_latest_xen_dom0_hardened.zfs linuxPackages_lqx.zfs linuxPackages_testing_bcachefs.zfs linuxPackages_xen_dom0.zfs linuxPackages_xen_dom0_hardened.zfs linuxPackages_zen.zfs minikube minishift os-prober perl530Packages.SysVirt perl532Packages.SysVirt python37Packages.libvirt python38Packages.libvirt python39Packages.libvirt rubyPackages.ruby-libvirt rubyPackages_2_5.ruby-libvirt rubyPackages_2_7.ruby-libvirt sanoid terraform-full terraform-providers.libvirt virt-manager virt-manager-qt virt-top virt-viewer virtlyst zfs zfstools
```
