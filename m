From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.9.0 -> 0.10.0
Date: Mon, 05 Jul 2021 15:44:55 +0000
Message-ID: <129318.c874202964@nixpkgs.nixlore.dev>
In-Reply-To: <129318@nixpkgs.nixlore.dev>
References: <129318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129318#issuecomment-874202964
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129318` at fe4d0fd0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  2 packages failed to build:

- aqemu <https://gist.github.com/0f73247e9f8e0ab489d8c62bea2bef47>
- cloud-init <https://gist.github.com/5b429b67d2ba352e1b606faac8280b1b>

  22 packages skipped due to time constraints:

- diffoscope
- libguestfs
- libvmi
- linuxPackages-libre.virtualbox
- linuxPackages_latest-libre.virtualbox
- linuxPackages_xanmod.virtualbox
- multibootusb
- python38Packages.guestfs
- python39Packages.guestfs
- qemu_full
- ...

  30 packages built successfully:

- alpine-make-vm-image
- cloud-utils
- cot (python38Packages.cot)
- gnome.gnome-boxes
- lima
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_12.virtualbox
- linuxPackages_5_13.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- out-of-tree
- python39Packages.cot
- qemu
- qemu-utils
- remmina
- solo5
- spice-gtk
- usbredir
- virt-manager
- virt-viewer
- virtualboxHardened

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/usbredir/default.nix:24:3:
```
   |
24 |   nativeBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129318` at fe4d0fd0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  1 package failed to build:

- cloud-init <https://gist.github.com/ad873488fd8f01af2ac915545db9b52c>

  2 packages skipped due to time constraints:

- qemu_full
- virt-manager-qt

  23 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-utils
- cot (python38Packages.cot)
- gnome.gnome-boxes
- libguestfs
- lima
- multibootusb
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qtemu
- remmina
- solo5
- spice-gtk
- usbredir
- vagrant
- virt-manager
- virt-viewer

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/usbredir/default.nix:24:3:
```
   |
24 |   nativeBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
