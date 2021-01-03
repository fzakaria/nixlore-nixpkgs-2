From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Sun, 03 Jan 2021 09:07:34 +0000
Message-ID: <107597.c753588371@nixpkgs.nixlore.dev>
In-Reply-To: <107597@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#issuecomment-753588371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107597` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- xmonad_log_applet

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

117 packages built:

- adapta-gtk-theme
- almanah
- atom
- atom-beta
- bubblemail
- calls
- cantata
- charliecloud
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- disnix
- disnixos
- docker (docker-edge ,docker_19_03)
- docker-gc
- docker_18_09
- dropbox-cli
- dydisnix
- dysnomia
- elementary-planner
- empathy (gnome3.empathy)
- enlightenment.enlightenment
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- far2l
- feedreader
- folks (gnome3.folks)
- gfbgraph (gnome3.gfbgraph)
- glusterfs
- gnome-multi-writer
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gnome-photos (gnome3.gnome-photos)
- gnome-recipes
- gvfs (gnome2.gvfs)
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.cheese
- gnome3.evolution
- gnome3.file-roller
- gnome3.geary
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-disk-utility
- gnome3.gnome-flashback
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-online-miners
- gnome3.gnome-panel
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- grilo-plugins (gnome3.grilo-plugins)
- gnome3.gvfs
- libgdata (gnome3.libgdata)
- libzapojit (gnome3.libzapojit)
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- shotwell (gnome3.shotwell)
- gnome3.totem
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- hal-flash
- libguestfs
- libvmi
- libxfs
- mailnagWithPlugins
- mate.mate-utils
- nfs-ganesha
- out-of-tree
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pipework
- psensor
- python37Packages.guestfs
- python37Packages.jupyter-repo2docker
- python38Packages.guestfs
- python38Packages.jupyter-repo2docker
- python39Packages.guestfs
- python39Packages.jupyter-repo2docker
- qemu_xen (qemu_xen_4_10)
- qubes-core-vchan-xen
- rabbitvcs
- rapid-photo-downloader
- spaceFM
- udiskie
- udisks (udisks2)
- usermount
- vagrant
- vifm-full
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)
- xfce.gigolo
- xfce.gvfs
- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.xfdesktop
- xfsprogs
- xfstests

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bubblemail:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

mailnagWithPlugins:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.guestfs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.guestfs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.guestfs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
