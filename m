From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.11 -> 1.1.12
Date: Mon, 12 Apr 2021 13:57:01 +0000
Message-ID: <119225.c817834349@nixpkgs.nixlore.dev>
In-Reply-To: <119225@nixpkgs.nixlore.dev>
References: <119225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119225#issuecomment-817834349
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119225` at 286b532c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python38Packages.cvxpy <https://gist.github.com/4bf1b21010e6536bb18f2934ee160077>
- python38Packages.qiskit <https://gist.github.com/4b7b7f3b3a38ca3c45f6e28d1e99a464>
- python38Packages.qiskit-aer <https://gist.github.com/5d801ad4c3e91ebd3aa36bf0e6f0ace1>
- python38Packages.qiskit-aqua <https://gist.github.com/df79dff668ee7e39c74c3c6481c8bbde>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/11a3f0822ec9b579eef816806852b8b0>
- python38Packages.qiskit-ignis <https://gist.github.com/2905faf3ad4992e17b3aebb6944f9a68>
- python39Packages.cvxpy <https://gist.github.com/5d598f6282b2e96815bf663455dde02f>
- python39Packages.qiskit <https://gist.github.com/a6cfdaadb3423d900cd975b3575669d7>
- python39Packages.qiskit-aer <https://gist.github.com/1059df411b8bcf55714cf5dbdd047644>
- python39Packages.qiskit-aqua <https://gist.github.com/9b2cd7e87627016f46d91fffea51d283>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/33ba72188df19a5b14b9e8c3b3c18338>
- python39Packages.qiskit-ignis <https://gist.github.com/1d11802c45db47ec123cb92f661769be>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119225` at 9b271e7a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/61220043da5a3dbddcc6be5b74dd80ff>
- python38Packages.qiskit-aqua <https://gist.github.com/be9ec07896c116f78e393c63d16ed48f>
- python39Packages.qiskit <https://gist.github.com/32c704860a16cca2f925923bbc4b8f7c>
- python39Packages.qiskit-aqua <https://gist.github.com/e19aadf0ea5e3f0e81deda4ec8596826>

  8 packages built successfully:

- python38Packages.cvxpy
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python39Packages.cvxpy
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
