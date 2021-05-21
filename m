From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maturin: 0.10.4 -> 0.10.6
Date: Fri, 21 May 2021 06:55:22 +0000
Message-ID: <123867.c845706843@nixpkgs.nixlore.dev>
In-Reply-To: <123867@nixpkgs.nixlore.dev>
References: <123867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123867#issuecomment-845706843
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123867` at 11307c1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python38Packages.qiskit-aer <https://gist.github.com/c1b32a89ce5897f25efb473cff37fb3a>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/5e8a2f61f74c9566cc85da2ab2cc1d42>
- python38Packages.qiskit-ignis <https://gist.github.com/8c5afb0ab1344ecbbd4f5d96f5f85484>
- python38Packages.qiskit-terra <https://gist.github.com/a9f085591117de70f1ac7b0b8ad77b74>
- python39Packages.qiskit-aer <https://gist.github.com/d3d6c00aad0c922bb23d00f6e8ffcd40>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/4b0b95b98568827a09e86c7e18df7e9a>
- python39Packages.qiskit-terra <https://gist.github.com/bdaac9f300b65a016cb6533a55b4ce28>

  9 packages skipped due to time constraints:

- chia
- python38Packages.johnnycanencrypt
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.tumpa
- python39Packages.adblock
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis

  26 packages built successfully:

- dyndnsc
- maturin
- python38Packages.adblock
- python38Packages.clvm-rs
- python38Packages.dependency-injector
- python38Packages.fastapi
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.json-logging
- python38Packages.retworkx
- python38Packages.snapshottest
- python38Packages.starlette
- python38Packages.wasmer
- python39Packages.clvm-rs
- python39Packages.dependency-injector
- python39Packages.fastapi
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.johnnycanencrypt
- python39Packages.json-logging
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.starlette
- python39Packages.tumpa
- python39Packages.wasmer
- qutebrowser

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
