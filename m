From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.codecov: 2.1.11 -> 2.1.12
Date: Wed, 25 Aug 2021 09:10:56 +0000
Message-ID: <135640.c905324063@nixpkgs.nixlore.dev>
In-Reply-To: <135640@nixpkgs.nixlore.dev>
References: <135640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135640#issuecomment-905324063
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135640` at 5a877797 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.stumpy
- python39Packages.stumpy

  9 packages failed to build:

- python38Packages.qiskit-aer <https://gist.github.com/4814ee5673e685784b8319859c90d96f>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/ddd61bbc98873eb60fec574cb386eb23>
- python38Packages.qiskit-terra <https://gist.github.com/1cab46855b5599e84deffe090bfeab1f>
- python38Packages.rl-coach <https://gist.github.com/41237ed871004754e130c96831c6c8ee>
- python39Packages.qiskit-aer <https://gist.github.com/58384e027f380f9c3d35128ebab6f593>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/6df007a33aed38f3c62321514809f73c>
- python39Packages.qiskit-ignis <https://gist.github.com/11571f23af6c40e9a3cec998a3e80905>
- python39Packages.qiskit-terra <https://gist.github.com/10cbc31f4ced3c01d1babf48be55ff5b>
- python39Packages.rl-coach <https://gist.github.com/53cc682bd575c543b6e9a1c6499e9699>

  10 packages skipped due to time constraints:

- home-assistant
- python38Packages.nipype
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.slack-sdk
- python39Packages.nipype
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.slack-sdk

  23 packages built successfully:

- errbot
- opsdroid
- python38Packages.codecov
- python38Packages.h3
- python38Packages.ibm-cloud-sdk-core
- python38Packages.ibm-watson
- python38Packages.kubernetes
- python38Packages.line_profiler
- python38Packages.openshift
- python38Packages.pc-ble-driver-py
- python38Packages.scikit-build
- python38Packages.slackclient
- python38Packages.tweedledum
- python39Packages.codecov
- python39Packages.h3
- python39Packages.ibm-cloud-sdk-core
- python39Packages.ibm-watson
- python39Packages.kubernetes
- python39Packages.line_profiler
- python39Packages.openshift
- python39Packages.scikit-build
- python39Packages.slackclient
- python39Packages.tweedledum

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
