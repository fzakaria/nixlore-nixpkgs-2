From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.4 -> 0.10.4, fix build
Date: Tue, 04 May 2021 01:21:00 +0000
Message-ID: <121637.c831632490@nixpkgs.nixlore.dev>
In-Reply-To: <121637@nixpkgs.nixlore.dev>
References: <121637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121637#issuecomment-831632490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121637` at 2f87975f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python38Packages.qiskit-aer <https://gist.github.com/5acb561a0a0118cf45da16ef8c1851c0>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/ca643510074c77191dd4f6fad2abe3be>
- python38Packages.qiskit-ignis <https://gist.github.com/1633f6b3e2d4ef3b1391c4f2b301a19b>
- python38Packages.qiskit-terra <https://gist.github.com/c5f6e425f4ca204cfe32e2913cbce3ca>
- python38Packages.starlette <https://gist.github.com/1208adbeea7b77076220f256dffe0f3d>
- python39Packages.qiskit-aer <https://gist.github.com/47922adb26ab90f83a73634ff4bbd418>
- python39Packages.qiskit-ignis <https://gist.github.com/b9e320fb67e5a86403660b7fc3c59633>
- python39Packages.qiskit-terra <https://gist.github.com/dc9da68d65ba0b8a4011584679f3f98f>

  13 packages skipped due to time constraints:

- python38Packages.fastapi
- python38Packages.johnnycanencrypt
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.tumpa
- python39Packages.adblock
- python39Packages.fastapi
- python39Packages.johnnycanencrypt
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- ...

  13 packages built successfully:

- maturin
- python38Packages.adblock
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.retworkx
- python38Packages.snapshottest
- python38Packages.wasmer
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.wasmer
- qutebrowser

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121637` at 2f87975f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/44575c49330bf6842a625a6fd9174866>
- python38Packages.starlette <https://gist.github.com/90362756788d6426f51cf9cc25d6d6cc>
- python39Packages.starlette <https://gist.github.com/46abd39bc4de58bdc594b967bdb96bf4>

  8 packages skipped due to time constraints:

- python38Packages.johnnycanencrypt
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.tumpa
- python39Packages.adblock
- python39Packages.fastapi
- python39Packages.qiskit
- python39Packages.qiskit-aqua

  23 packages built successfully:

- maturin
- python38Packages.adblock
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.retworkx
- python38Packages.snapshottest
- python38Packages.wasmer
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.johnnycanencrypt
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.retworkx
- python39Packages.snapshottest
- python39Packages.tumpa
- python39Packages.wasmer
- qutebrowser

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
