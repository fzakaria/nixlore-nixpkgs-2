From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cleanup
Date: Wed, 11 Aug 2021 22:56:21 +0000
Message-ID: <133516.c897213776@nixpkgs.nixlore.dev>
In-Reply-To: <133516@nixpkgs.nixlore.dev>
References: <133516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133516#issuecomment-897213776
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133516` at 0aa980dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

  36 packages skipped due to time constraints:

- adapta-gtk-theme
- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- denemo
- gsmartcontrol
- gtkpod
- libceph
- lilypond-with-fonts
- ...

  67 packages built successfully:

- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- collectd
- collectd-data
- diffoscope
- disorderfs
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- frescobaldi
- gnome.gnome-boxes
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- rep (kakounePlugins.rep)
- ledmon
- libgpod
- libguestfs
- libvirt
- libvirt-glib
- libvmi
- lilypond
- luksmeta
- minikube
- minishift
- nixopsUnstable
- pantheon.elementary-session-settings
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- sanoid
- sg3_utils
- smartmontools
- solfege
- t1utils
- tang
- terraform-providers.libvirt
- tgt
- tlp
- udiskie
- vagrant
- vimix-gtk-themes
- virt-manager
- virt-top
- virt-viewer
- virtlyst
- whitesur-gtk-theme
- zfs (zfsStable ,zfsUnstable)
- zfstools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/sg3_utils/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 133516` at 0aa980dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- libvirt_5_9_0
- libvmi
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable
- spring
- springLobby

  29 packages skipped due to time constraints:

- adapta-gtk-theme
- bareos
- ccache
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- denemo
- gtkpod
- libceph
- lilypond-with-fonts
- ...

  60 packages built successfully:

- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccacheStdenv
- chrome-gnome-shell
- collectd
- collectd-data
- disorderfs
- docker-machine-kvm
- docker-machine-kvm2
- frescobaldi
- gnome.gnome-boxes
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gsmartcontrol
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- rep (kakounePlugins.rep)
- ledmon
- libgpod
- libguestfs
- libvirt
- libvirt-glib
- lilypond
- minikube
- minishift
- nixopsUnstable
- pantheon.elementary-music
- pantheon.elementary-session-settings
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt
- sanoid
- sg3_utils
- smartmontools
- solfege
- t1utils
- terraform-full
- terraform-providers.libvirt
- tgt
- tlp
- udiskie
- vagrant
- vimix-gtk-themes
- virt-manager
- virt-top
- virt-viewer
- whitesur-gtk-theme
- zfs (zfsStable ,zfsUnstable)
- zfstools

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/sg3_utils/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
