From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.4 -> 0.10.4, fix build
Date: Tue, 04 May 2021 05:58:33 +0000
Message-ID: <121637.r650902934@nixpkgs.nixlore.dev>
In-Reply-To: <121637@nixpkgs.nixlore.dev>
References: <121637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121637#pullrequestreview-650902934
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Seems I missed some updates even though I am watching the maturin repo ;).

Result of `nixpkgs-review pr 121637` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.fastapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.starlette

  30 packages built:

- maturin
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
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.tumpa
- python39Packages.wasmer
- qutebrowser

Seems like fastapi and starlette were already broken.

Also, the passthru test seems to be broken, I'll do a separate PR for that.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
