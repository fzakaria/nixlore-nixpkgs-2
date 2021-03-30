From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 1.8.2 -> 1.8.5
Date: Tue, 30 Mar 2021 00:08:58 +0000
Message-ID: <117987.c809806813@nixpkgs.nixlore.dev>
In-Reply-To: <117987@nixpkgs.nixlore.dev>
References: <117987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117987#issuecomment-809806813
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117987` at 10b3ed18 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lizardfs

  7 packages failed to build:

- python38Packages.qiskit-aer <https://gist.github.com/438e90aa9ffd12c8dbdf115e80914529>
- python38Packages.qiskit-ignis <https://gist.github.com/2138d5c560cef5f818e02888884f738f>
- python39Packages.qiskit <https://gist.github.com/944f617fbca5e715e1ade092c9ebb1b7>
- python39Packages.qiskit-aer <https://gist.github.com/64ac27ff1ca1300fe9b8f89c3253763e>
- python39Packages.qiskit-aqua <https://gist.github.com/9a5f7f0f848cbbcc0b7908b77afcb1f3>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/dd6fcec6873f0228b847a36b54fcc7c4>
- python39Packages.qiskit-ignis <https://gist.github.com/fd09b1e714ad66f89a804ae1bc38b21c>

  19 packages skipped due to time constraints:

- bear
- far2l
- hal-hardware-analyzer
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-adaptive
- kodiPackages.joystick
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- ...

  3 packages built successfully:

- gerbera
- mtxclient
- spdlog (spdlog_1)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
