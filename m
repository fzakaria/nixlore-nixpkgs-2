From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 1.8.5 -> 1.9.2
Date: Wed, 18 Aug 2021 13:52:26 +0000
Message-ID: <134609.c901133744@nixpkgs.nixlore.dev>
In-Reply-To: <134609@nixpkgs.nixlore.dev>
References: <134609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134609#issuecomment-901133744
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134609` at 7321b0cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages skipped due to time constraints:

- far2l
- gerbera
- hal-hardware-analyzer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- ...

  16 packages built successfully:

- bear
- cherrytree
- mtxclient
- pc-ble-driver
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
- spdlog (spdlog_1)

--------

Result of `nixpkgs-review pr 134609` at 7321b0cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/6e2b9c95658ab5f8850d584e42197474>
- python38Packages.qiskit-aer <https://gist.github.com/306e4365dfd8fbaeefb26a4325a3ed6b>
- python38Packages.qiskit-aqua <https://gist.github.com/eda9ac6b6a64a05b7aad446a98a6b450>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/75af6c14d6f570174e71abcd2ccc8c76>
- python38Packages.qiskit-ignis <https://gist.github.com/0a6e6076ac5c1a148f84329615bd2c14>
- python39Packages.qiskit <https://gist.github.com/1e4b459d168241333fbe46d727af3136>
- python39Packages.qiskit-aer <https://gist.github.com/e9c25d421af13037c0e8dcf6a161131b>
- python39Packages.qiskit-aqua <https://gist.github.com/4affadd4625f73fc353e8ad186c148d5>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/be1860e25fe2a5062eb0cc855930521c>
- python39Packages.qiskit-ignis <https://gist.github.com/6e171e1077892a96ad296106412406d9>

  20 packages skipped due to time constraints:

- far2l
- gerbera
- hal-hardware-analyzer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- ...

  5 packages built successfully:

- bear
- mtxclient
- pc-ble-driver
- python38Packages.pc-ble-driver-py
- spdlog (spdlog_1)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
