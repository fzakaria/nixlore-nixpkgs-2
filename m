From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.distro: 1.5.0 -> 1.6.0
Date: Sun, 01 Aug 2021 17:42:11 +0000
Message-ID: <132300.c890560119@nixpkgs.nixlore.dev>
In-Reply-To: <132300@nixpkgs.nixlore.dev>
References: <132300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132300#issuecomment-890560119
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132300` at e4c0b56f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- awscli2 <https://gist.github.com/d925c8ba541484a1a00cef2791eab93f>
- certbot <https://gist.github.com/113bf4131f62105f651762f3d65a1596> (python39Packages.certbot)
- chipsec <https://gist.github.com/1be72487398bdb783ebde34acfaac56e>
- conan <https://gist.github.com/d0d626103254a96859782a8cb92e45e3>
- python38Packages.certbot <https://gist.github.com/8752168a1004e2755b615cef10be250c>
- python38Packages.certbot-dns-cloudflare <https://gist.github.com/324fb58662961a267d5a225f9f23a83c>
- python38Packages.certbot-dns-rfc2136 <https://gist.github.com/b9e939f6326b0614dedc35ce53157542>
- python38Packages.certbot-dns-route53 <https://gist.github.com/8813e6163cb81f564bafea91cf86522f>
- python38Packages.qiskit-terra <https://gist.github.com/f51cf0e4358e34a1da2b215408f890ad>
- python39Packages.certbot-dns-cloudflare <https://gist.github.com/52159d4f76a2246b6fa7a31f0dfb9db6>
- python39Packages.certbot-dns-rfc2136 <https://gist.github.com/d1592a46a70f068d167dc60c577621a8>
- python39Packages.certbot-dns-route53 <https://gist.github.com/e23fd7268ae168e4867e21731d49a3b4>
- python39Packages.qiskit <https://gist.github.com/e916c997954af36c585dc854d9753d82>
- python39Packages.qiskit-aer <https://gist.github.com/592fa386dcd70b728fa6748a42e69e56>
- python39Packages.qiskit-aqua <https://gist.github.com/17ddd76ba3e09974d1007f1ede5366dd>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/d2ed212baf7a4de80fd768bf3f9f833a>
- python39Packages.qiskit-ignis <https://gist.github.com/19138cdb24389ebbefde94d1ccae2823>
- python39Packages.qiskit-terra <https://gist.github.com/f9358b55bcf024a42f55d54a514866b6>

  12 packages skipped due to time constraints:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- devpi-client
- home-assistant
- hydra-unstable
- pepper
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- ...

  57 packages built successfully:

- arion
- auto-cpufreq
- blocksat-cli (python39Packages.blocksat-cli)
- breezy (python39Packages.breezy)
- cabal2nix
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
- mate.mate-tweak
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- paperwork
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
- python39Packages.ruyaml
- python39Packages.scikit-build
- python39Packages.tweedledum
- python39Packages.zulip
- ssh-import-id
- tahoe-lafs
- vcstool
- zulip-term

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132300` at e4c0b56f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.chipsec
- linuxPackages_hardkernel_latest.chipsec

  11 packages failed to build:

- awscli2 <https://gist.github.com/862221a2430dfdb929bb8dd95fde585f>
- certbot <https://gist.github.com/ee81afe9df2c40c304382e448495d85c> (python39Packages.certbot)
- certbot-full <https://gist.github.com/672ff014bd48aed6f8737ef514ab4786>
- conan <https://gist.github.com/fd71e0ae2d4cce9ee39748f5efe538e3>
- python38Packages.certbot <https://gist.github.com/2bd925d05fdf5c70d5ff64f7cb2b598a>
- python38Packages.certbot-dns-cloudflare <https://gist.github.com/b3e54f131784287d7fcef2f604a95cef>
- python38Packages.certbot-dns-rfc2136 <https://gist.github.com/c00392d97a9600c62eccc4c3dd59c687>
- python38Packages.certbot-dns-route53 <https://gist.github.com/fa036b551d95e0581293fa9c99bba899>
- python39Packages.certbot-dns-cloudflare <https://gist.github.com/29f39d8b98fc2a1b2413d1cceaa6ce78>
- python39Packages.certbot-dns-rfc2136 <https://gist.github.com/9845f6dd36ab63886c4abbb6ca89e686>
- python39Packages.certbot-dns-route53 <https://gist.github.com/327398fd4e35e32fdb00f71188acf7f3>

  21 packages skipped due to time constraints:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- devpi-client
- home-assistant
- hydra-unstable
- linuxPackages-libre.chipsec
- linuxPackages_latest-libre.chipsec
- lutris
- lutris-free
- ...

  76 packages built successfully:

- arion
- auto-cpufreq
- blocksat-cli (python39Packages.blocksat-cli)
- breezy (python39Packages.breezy)
- cabal2nix
- chipsec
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
- mate.mate-tweak
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- paperwork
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
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-terra
- python39Packages.ruyaml
- python39Packages.scikit-build
- python39Packages.tweedledum
- python39Packages.zulip
- ssh-import-id
- tahoe-lafs
- vcstool
- zulip-term

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
