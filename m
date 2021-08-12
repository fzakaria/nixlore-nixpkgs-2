From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.distro: 1.5.0 -> 1.6.0
Date: Thu, 12 Aug 2021 17:12:43 +0000
Message-ID: <132300.c897815472@nixpkgs.nixlore.dev>
In-Reply-To: <132300@nixpkgs.nixlore.dev>
References: <132300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132300#issuecomment-897815472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 132300` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- linuxPackages-libre.chipsec
- linuxPackages_hardkernel_4_14.chipsec
- linuxPackages_hardkernel_latest.chipsec
- linuxPackages_latest-libre.chipsec
- pepper

  1 package failed to build and already failed to build on hydra master:

- devpi-client: log was empty

  13 packages failed to build and are new build failures:

- awscli2: log was empty
- certbot: log was empty
- (python39Packages.certbot): log was empty
- certbot-full: log was empty
- conan: log was empty
- paperwork: log was empty
- python38Packages.certbot: log was empty
- python38Packages.certbot-dns-cloudflare: log was empty
- python38Packages.certbot-dns-rfc2136: log was empty
- python38Packages.certbot-dns-route53: log was empty
- python39Packages.certbot-dns-cloudflare: log was empty
- python39Packages.certbot-dns-rfc2136: log was empty
- python39Packages.certbot-dns-route53: log was empty

92 packages built:

- arion
- auto-cpufreq
- blocksat-cli (python39Packages.blocksat-cli)
- breezy (python39Packages.breezy)
- cabal2nix
- chipsec
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cozy
- dep2nix
- distgen
- docker-compose
- dvc
- dvc-with-remotes
- flatpak-builder
- gns3-gui
- gns3-server
- haskellPackages.cabal2nix-unstable
- home-assistant
- hydra-unstable
- linuxPackages.chipsec (linuxPackages_5_10.chipsec)
- linuxPackages_4_14.chipsec
- linuxPackages_4_19.chipsec
- linuxPackages_4_4.chipsec
- linuxPackages_4_9.chipsec
- linuxPackages_5_12.chipsec
- linuxPackages_5_13.chipsec (linuxPackages_latest.chipsec)
- linuxPackages_5_4.chipsec
- linuxPackages_hardened.chipsec
- linuxPackages_latest_hardened.chipsec
- linuxPackages_lqx.chipsec
- linuxPackages_testing_bcachefs.chipsec
- linuxPackages_xanmod.chipsec
- linuxPackages_zen.chipsec
- lutris
- lutris-free
- lutris-unwrapped
- mate.mate-tweak
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- pastebinit
- python38Packages.blocksat-cli
- python38Packages.breezy
- python38Packages.check-manifest
- python38Packages.distro
- python38Packages.google-compute-engine
- python38Packages.h3
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.line_profiler
- python38Packages.openpaperwork-core
- python38Packages.openpaperwork-gtk
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pc-ble-driver-py
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.ruyaml
- python38Packages.scikit-build
- python38Packages.tweedledum
- python38Packages.zulip
- python39Packages.check-manifest
- python39Packages.distro
- python39Packages.h3
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.line_profiler
- python39Packages.openpaperwork-core
- python39Packages.openpaperwork-gtk
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.ruyaml
- python39Packages.scikit-build
- python39Packages.tweedledum
- python39Packages.zulip
- salt
- ssh-import-id
- tahoe-lafs
- vcstool
- zulip-term
