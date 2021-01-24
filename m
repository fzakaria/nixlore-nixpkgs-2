From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maturin: 0.8.3 -> 0.9.0
Date: Sun, 24 Jan 2021 10:03:29 +0000
Message-ID: <110095.c766321754@nixpkgs.nixlore.dev>
In-Reply-To: <110095@nixpkgs.nixlore.dev>
References: <110095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110095#issuecomment-766321754
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  `python3Packages.wasmer` needed to be updated in lockstep with `maturin`.

Seems all issues are resolved now (the `fastapi` and `starlette` build failures are unrelated and builds already fail on Hydra):

Result of `nixpkgs-review pr 110095` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.starlette

  2 packages failed to build:

- python38Packages.fastapi
- python38Packages.starlette

  39 packages built:

- maturin (pyo3-pack)
- python37Packages.adblock
- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.johnnycanencrypt
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-ignis
- python37Packages.qiskit-terra
- python37Packages.retworkx
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.tumpa
- python37Packages.wasmer
- python38Packages.adblock
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.johnnycanencrypt
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.retworkx
- python38Packages.snapshottest
- python38Packages.tumpa
- python38Packages.wasmer
- python39Packages.adblock
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.johnnycanencrypt
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.tumpa
- python39Packages.wasmer
