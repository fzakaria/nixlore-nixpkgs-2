From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 5.13.1 -> 5.14.1
Date: Wed, 22 Sep 2021 05:44:11 +0000
Message-ID: <138886.c924604536@nixpkgs.nixlore.dev>
In-Reply-To: <138886@nixpkgs.nixlore.dev>
References: <138886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138886#issuecomment-924604536
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138886` at b483ef3c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- collectd
- collectd-data
- libvmi
- qemu_xen
- qemu_xen_4_10
- qubes-core-vchan-xen

  6 packages failed to build:

- dduper <https://gist.github.com/d4ad6114499a5af92aef64ec1a841d27>
- gnome.gnome-documents <https://gist.github.com/52bc9b59d8b53fb26bf6c07f4ce8a639>
- gnome.gnome-todo <https://gist.github.com/4036cba6224ca58ca00276767968043b>
- python38Packages.jupyter-repo2docker <https://gist.github.com/c0596f51d18fe19d8056b5e103bf69ce>
- python39Packages.jupyter-repo2docker <https://gist.github.com/abd3e2e396c7fbb3ba1022497b6abeb8>
- xmonad_log_applet <https://gist.github.com/a87c04fe21ad8ab309cb53ad1e1c6d0d>

  29 packages skipped due to time constraints:

- adapta-gtk-theme
- bareos
- calls
- cantata
- clementine
- empathy (gnome.empathy)
- enlightenment.enlightenment
- evolution-ews
- far2l
- feedreader
- ...

  93 packages built successfully:

- almanah
- bedup (python39Packages.bedup)
- btrbk
- btrfs-progs
- bubblemail
- buildah
- buildah-unwrapped
- charliecloud
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- compsize
- containerd
- containerd_1_4
- coreaction
- corefm
- cri-o
- cri-o-unwrapped
- dive
- docker (docker-edge ,docker_20_10)
- docker-gc
- dockle
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- exaile
- fn-cli
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-multi-writer
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome-recipes
- gnome.bijiben (gnome.gnome-notes)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-disk-utility
- gnome.gnome-initial-setup
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- grype
- kgx
- libcsys
- lxd
- mailnagWithPlugins
- minishift
- nix-prefetch-docker
- out-of-tree
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.extra-elementary-contracts
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pipework
- podman
- podman-unwrapped
- psensor
- python38Packages.bedup
- rabbitvcs
- rapid-photo-downloader
- skopeo
- spaceFM
- udiskie
- udisks (udisks2)
- usermount
- vifm-full
- vimix-gtk-themes
- whitesur-gtk-theme

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138886` at b483ef3c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- dduper <https://gist.github.com/a0a05746a1b06b4d71a7dd0e0756d86b>
- gnome.gnome-documents <https://gist.github.com/e9d975aecaedbc8cbe90270c6de86738>
- gnome.gnome-todo <https://gist.github.com/ba21aeade19e240a08e845f1c8f54433>
- python38Packages.jupyter-repo2docker <https://gist.github.com/768afe70704a8932da50a54f034b6883>
- python39Packages.jupyter-repo2docker <https://gist.github.com/55f21e1386584bfaef829a075c2ab148>
- xmonad_log_applet <https://gist.github.com/422a49d155de8b360407e429eee53135>

  48 packages skipped due to time constraints:

- adapta-gtk-theme
- bareos
- bees
- calls
- cantata
- clementine
- clementineUnfree
- collectd
- collectd-data
- dockle
- ...

  91 packages built successfully:

- almanah
- bedup (python39Packages.bedup)
- btrbk
- btrfs-progs
- bubblemail
- buildah
- buildah-unwrapped
- charliecloud
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- compsize
- containerd
- containerd_1_4
- coreaction
- corefm
- cri-o
- cri-o-unwrapped
- dive
- docker (docker-edge ,docker_20_10)
- docker-gc
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- exaile
- fn-cli
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- glusterfs
- gnome-multi-writer
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome-recipes
- gnome.bijiben (gnome.gnome-notes)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-contacts
- gnome.gnome-disk-utility
- gnome.gnome-initial-setup
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- kgx
- libcsys
- mailnagWithPlugins
- nix-prefetch-docker
- nvidia-docker
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.extra-elementary-contracts
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- pipework
- podman
- podman-unwrapped
- psensor
- python38Packages.bedup
- rabbitvcs
- rapid-photo-downloader
- skopeo
- udiskie
- udisks (udisks2)
- usermount
- vimix-gtk-themes
- whitesur-gtk-theme

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
