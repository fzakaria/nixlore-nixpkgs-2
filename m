From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 1.4.3 -> 1.5.0
Date: Fri, 15 Jul 2022 10:18:12 +0000
Message-ID: <181358.c1185400092@nixpkgs.nixlore.dev>
In-Reply-To: <181358@nixpkgs.nixlore.dev>
References: <181358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181358#issuecomment-1185400092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO:
- [ ] pin python310Packages.pygit2 to libgit2 1.4.X, add me as maintainer

---

Result of nixpkgs-review pr 181358 run on x86_64-linux 1

78 packages marked as broken and skipped:

- jucipp
- julia
- julia-stable
- julia_15
- kexi
- libsForQt512.akregator
- libsForQt512.bismuth
- libsForQt512.dolphin
- libsForQt512.dolphin-plugins
- libsForQt512.dragon
- libsForQt512.kate
- libsForQt512.kde-cli-tools
- libsForQt512.kdepim-addons
- libsForQt512.kdeplasma-addons
- libsForQt512.kdev-php
- libsForQt512.kdev-python
- libsForQt512.kdevelop
- libsForQt512.kdevelop-unwrapped
- libsForQt512.khotkeys
- libsForQt512.kig
- libsForQt512.kinfocenter
- libsForQt512.kmail
- libsForQt512.kmail-account-wizard
- libsForQt512.kmenuedit
- libsForQt512.kompare
- libsForQt512.krohnkite
- libsForQt512.ktexteditor
- libsForQt512.ktouch
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.parachute
- libsForQt512.pim-data-exporter
- libsForQt512.plasma-browser-integration
- libsForQt512.plasma-desktop
- libsForQt512.plasma-disks
- libsForQt512.plasma-mobile
- libsForQt512.plasma-sdk
- libsForQt512.plasma-workspace
- libsForQt512.powerdevil
- libsForQt512.rocs
- libsForQt512.systemsettings
- libsForQt514.akregator
- libsForQt514.bismuth
- libsForQt514.dolphin
- libsForQt514.dolphin-plugins
- libsForQt514.dragon
- libsForQt514.kate
- libsForQt514.kde-cli-tools
- libsForQt514.kdepim-addons
- libsForQt514.kdeplasma-addons
- libsForQt514.kdev-php
- libsForQt514.kdev-python
- libsForQt514.kdevelop
- libsForQt514.kdevelop-unwrapped
- libsForQt514.khotkeys
- libsForQt514.kig
- libsForQt514.kinfocenter
- libsForQt514.kmail
- libsForQt514.kmail-account-wizard
- libsForQt514.kmenuedit
- libsForQt514.kompare
- libsForQt514.krohnkite
- libsForQt514.ktexteditor
- libsForQt514.ktouch
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.parachute
- libsForQt514.pim-data-exporter
- libsForQt514.plasma-browser-integration
- libsForQt514.plasma-desktop
- libsForQt514.plasma-disks
- libsForQt514.plasma-mobile
- libsForQt514.plasma-sdk
- libsForQt514.plasma-workspace
- libsForQt514.powerdevil
- libsForQt514.rocs
- libsForQt514.systemsettings
- swift

1 package failed to build and already failed to build on hydra master:

- jami-client-qt: log was empty

18 packages failed to build and are new build failures:

- dvc: log was empty
- dvc-with-remotes: log was empty
- git-annex-metadata-gui: log was empty
- gitfs: log was empty
- gitless: log was empty
- mercurialFull: log was empty
- powerline: log was empty
- (python310Packages.powerline): log was empty
- python310Packages.git-annex-adapter: log was empty
- python310Packages.pygit2: plain log <https://termbin.com/gt6w>
- python310Packages.scmrepo: log was empty
- python39Packages.git-annex-adapter: log was empty
- python39Packages.powerline: log was empty
- python39Packages.pygit2: log was empty
- python39Packages.scmrepo: log was empty
- sourcehut.gitsrht: log was empty
- sourcehut.listssrht: log was empty
- sourcehut.mansrht: log was empty

76 packages built:

- amarok (amarok-kf5)
- amp
- broot
- calligra
- cargo-raze
- cargo-update
- fritzing
- git-series
- gitg (gnome.gitg)
- gitstatus
- gnome-builder
- gnuastro
- guile-git
- haskellPackages.gi-ggit
- horizon-eda
- jami-daemon
- jami-libclient
- kbibtex
- kile
- kup
- l2md
- libgit2
- libgit2-glib
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.bismuth (libsForQt515.bismuth ,plasma5Packages.bismuth)
- libsForQt5.dolphin (libsForQt515.dolphin ,plasma5Packages.dolphin)
- libsForQt5.dolphin-plugins (libsForQt515.dolphin-plugins ,plasma5Packages.dolphin-plugins)
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kate (libsForQt515.kate ,plasma5Packages.kate)
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (libsForQt515.kdev-php ,plasma5Packages.kdev-php)
- libsForQt5.kdev-python (libsForQt515.kdev-python ,plasma5Packages.kdev-python)
- libsForQt5.kdevelop (libsForQt515.kdevelop ,plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (libsForQt515.kdevelop-unwrapped ,plasma5Packages.kdevelop-unwrapped)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kig (libsForQt515.kig ,plasma5Packages.kig)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmail (libsForQt515.kmail ,plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (libsForQt515.kmail-account-wizard ,plasma5Packages.kmail-account-wizard)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- libsForQt5.kompare (libsForQt515.kompare ,plasma5Packages.kompare)
- libsForQt5.krohnkite (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.ktexteditor (libsForQt515.ktexteditor ,plasma5Packages.ktexteditor)
- libsForQt5.ktouch (libsForQt515.ktouch ,plasma5Packages.ktouch)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.pim-data-exporter (libsForQt515.pim-data-exporter ,plasma5Packages.pim-data-exporter)
- libsForQt5.plasma-browser-integration (libsForQt515.plasma-browser-integration ,plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (libsForQt515.plasma-disks ,plasma5Packages.plasma-disks)
- libsForQt5.plasma-mobile (libsForQt515.plasma-mobile ,plasma5Packages.plasma-mobile)
- libsForQt5.plasma-sdk (libsForQt515.plasma-sdk ,plasma5Packages.plasma-sdk)
- libsForQt5.plasma-workspace (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- libsForQt5.rocs (libsForQt515.rocs ,plasma5Packages.rocs)
- libsForQt5.systemsettings (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- lightly-qt
- pantheon-tweaks
- pantheon.elementary-code
- pantheon.elementary-files
- pharo
- pharo-launcher
- pharo-spur32
- pharo-spur64
- pijul
- powerline-rs
- public-inbox
- stagit
- starship
- subsurface
- vala-language-server
- wacomtablet
- zsh-powerlevel10k
