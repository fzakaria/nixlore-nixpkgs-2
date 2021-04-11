From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch2: 2.13.4 -> 2.13.5
Date: Sun, 11 Apr 2021 08:14:19 +0000
Message-ID: <119101.c817268669@nixpkgs.nixlore.dev>
In-Reply-To: <119101@nixpkgs.nixlore.dev>
References: <119101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119101#issuecomment-817268669
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119101` at af998050 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- giada
- keyfinder
- python38Packages.tiledb
- python39Packages.tiledb

  12 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/b92766d99f6654a921158431c248bd87>
- python38Packages.qiskit-aer <https://gist.github.com/27ba0a56dda6bd067e759d7f0b5f6a2e>
- python38Packages.qiskit-aqua <https://gist.github.com/66813ad9bb554d2af9283f65314b275a>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/9225401f66c524cd2b3c688b2550a590>
- python38Packages.qiskit-ignis <https://gist.github.com/af40b57e61b773e85d63f19aa97d2998>
- python39Packages.qiskit <https://gist.github.com/93973c37bd052f923e1fb01ad5766cda>
- python39Packages.qiskit-aer <https://gist.github.com/1fad01cc1882861831ef61fc34dddbe7>
- python39Packages.qiskit-aqua <https://gist.github.com/d57f01002304def21e847747810f18f0>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/6a6cf439db7bcaca7ac68a4215444126>
- python39Packages.qiskit-ignis <https://gist.github.com/c957cc8ebd5559b4e1ad7fc46a22921a>
- yuzu-ea <https://gist.github.com/5320f13d77e5014f135cf0e91362f88c>
- yuzu-mainline <https://gist.github.com/e40149c93821e070f1f477f7cc7aade6>

  5 packages skipped due to time constraints:

- cloudcompare
- fcppt
- irods
- irods-icommands
- pdal

  14 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- catch2
- grip-search
- keyfinder-cli
- libjson-rpc-cpp
- libkeyfinder
- nrfutil
- nuspell
- pc-ble-driver
- python38Packages.pc-ble-driver-py
- tiledb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119101` at af998050 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- keyfinder
- python38Packages.tiledb
- python39Packages.tiledb

  6 packages skipped due to time constraints:

- beets
- cloudcompare
- fcppt
- imgbrd-grabber
- irods
- irods-icommands

  28 packages built successfully:

- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- catch2
- d-seams
- giada
- grip-search
- keyfinder-cli
- libjson-rpc-cpp
- libkeyfinder
- nrfutil
- nuspell
- pc-ble-driver
- pdal
- python38Packages.pc-ble-driver-py
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- tiledb
- yuzu-ea
- yuzu-mainline
