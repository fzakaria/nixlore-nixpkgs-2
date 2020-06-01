From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smartmontools-db: 4883 -> 5033
Date: Mon, 01 Jun 2020 23:55:47 +0000
Message-ID: <89335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89335
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are a lot of new devices added to the Smartmontools DB. Last time we've updated it was about three months ago in #81099.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of running nixpkgs-review (none seems to be related to smartmontools):
```
2 package marked as broken and skipped:
docker-machine-xhyve tlspool

8 package failed to build:
gnome3.gnome-boxes libguestfs libguestfs-with-appliance libvmi python27Packages.guestfs python37Packages.guestfs python38Packages.
guestfs vagrant

73 package built:
ceph ceph-client collectd collectd-data deepin.dde-api deepin.dde-control-center deepin.dde-daemon deepin.dde-dock deepin.dde-file
-manager deepin.dde-kwin deepin.dde-launcher deepin.dde-session-ui deepin.deepin-desktop-base deepin.deepin-desktop-schemas deepin
.deepin-wallpapers deepin.startdde docker-machine-kvm docker-machine-kvm2 easysnap grub2 grub2_efi grub2_pvgrub_image grub2_xen gs
martcontrol libceph libvirt libvirt-glib libvirt_5_9_0 linuxPackages-libre.zfs linuxPackages.zfs linuxPackages_4_14.zfs linuxPacka
ges_4_19.zfs linuxPackages_4_4.zfs linuxPackages_4_9.zfs linuxPackages_5_6.zfs linuxPackages_hardened.zfs linuxPackages_latest-lib
re.zfs linuxPackages_latest_hardened.zfs linuxPackages_latest_xen_dom0.zfs linuxPackages_latest_xen_dom0_hardened.zfs linuxPackage
s_testing_bcachefs.zfs linuxPackages_xen_dom0.zfs linuxPackages_xen_dom0_hardened.zfs minikube minishift nixops nixopsUnstable nix
ops_1_6_1 ocamlPackages.ocaml_libvirt os-prober perl528Packages.SysVirt perl530Packages.SysVirt python27Packages.libvirt python37P
ackages.libvirt python38Packages.libvirt rubyPackages.ruby-libvirt rubyPackages_2_5.ruby-libvirt rubyPackages_2_7.ruby-libvirt sam
ba4Full sanoid smartmontools terraform-full terraform-provider-libvirt terraform_0_11-full terragrunt tlp virtmanager virtmanager-
qt virt-top virtviewer virtlyst zfs zfstools
```
---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/89335)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89335
base-commit: b6f084797a4f4e38b6fdca49c750f8ea017f3e0a
