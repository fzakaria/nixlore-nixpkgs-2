From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bridge-utils: 1.5 -> 1.7.1
Date: Mon, 13 Sep 2021 22:01:42 +0000
Message-ID: <137670.c918610931@nixpkgs.nixlore.dev>
In-Reply-To: <137670@nixpkgs.nixlore.dev>
References: <137670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137670#issuecomment-918610931
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137670` at 05a63390 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvirt_5_9_0

  1 package skipped due to time constraints:

- virt-manager-qt

  39 packages built successfully:

- bridge-utils
- collectd
- collectd-data
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- k3s
- libguestfs
- libvirt
- libvirt-glib
- libvmi
- minikube
- minishift
- nixopsUnstable
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- pipework
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtlyst
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/bridge-utils/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/bridge-utils/default.nix:12:15:
```
   |
12 |   patches = [ ./autoconf-ar.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 137670` at 05a63390 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- collectd
- collectd-data
- libvirt_5_9_0
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  29 packages built successfully:

- bridge-utils
- docker-machine-kvm
- docker-machine-kvm2
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- k3s
- libguestfs
- libvirt
- libvirt-glib
- minikube
- minishift
- nixopsUnstable
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- pipework
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/bridge-utils/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/os-specific/linux/bridge-utils/default.nix:12:15:
```
   |
12 |   patches = [ ./autoconf-ar.patch ];
   |               ^
```
