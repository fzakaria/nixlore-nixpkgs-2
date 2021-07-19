From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.uncertainties: 3.1.5 -> 3.1.6
Date: Mon, 19 Jul 2021 19:55:04 +0000
Message-ID: <130655.c882816525@nixpkgs.nixlore.dev>
In-Reply-To: <130655@nixpkgs.nixlore.dev>
References: <130655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130655#issuecomment-882816525
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130655` at 3a310494 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- datasette <https://gist.github.com/8d51ede2c175d3b43dba862496c75f54> (python38Packages.datasette)
- python38Packages.castepxbin <https://gist.github.com/ed19a0ffdb52176bc73efd7ef4218fc7>
- python38Packages.pint <https://gist.github.com/b626ce82c1970f6bf7ca99c50a73aff0>
- python38Packages.pymatgen <https://gist.github.com/f4755bea05797dd03b6564aa2cf9861f>
- python38Packages.pymatgen-lammps <https://gist.github.com/fb89fff9a2864006b7d9ad282249d358>
- python38Packages.qcelemental <https://gist.github.com/88d993e155e3e1fde7d92556e2154c09>
- python38Packages.uncertainties <https://gist.github.com/9a314f08f69cabd463c090e39ec588ba>
- python39Packages.castepxbin <https://gist.github.com/40cdb570bea4e76a5b605854c3dba621>
- python39Packages.datasette <https://gist.github.com/a807eeb125f2d5fc013b0e1a13b3b71d>
- python39Packages.pint <https://gist.github.com/745f473ebf93d9be514e9c2f3ae4f43d>
- python39Packages.pymatgen <https://gist.github.com/8b72c8227f1f835fbdd8c0030f8b7115>
- python39Packages.pymatgen-lammps <https://gist.github.com/cb25ef4344ed635d15278bf090285c25>
- python39Packages.qcelemental <https://gist.github.com/90f7b4bd95b698423ec129f1d7982ee1>
- python39Packages.uncertainties <https://gist.github.com/1bfdcaf00197f899cfa44c1eba20748c>

  2 packages skipped due to time constraints:

- python38Packages.sumo
- python39Packages.sumo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130655` at 3a310494 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/add70f49950a4f9476fd0a83fba6940a>
- python39Packages.pymatgen-lammps <https://gist.github.com/a9d4d2f060b3a31c039429d5456b5dea>

  2 packages skipped due to time constraints:

- python38Packages.sumo
- python39Packages.sumo

  14 packages built successfully:

- datasette (python38Packages.datasette)
- python38Packages.castepxbin
- python38Packages.pint
- python38Packages.pymatgen
- python38Packages.qcelemental
- python38Packages.qcengine
- python38Packages.uncertainties
- python39Packages.castepxbin
- python39Packages.datasette
- python39Packages.pint
- python39Packages.pymatgen
- python39Packages.qcelemental
- python39Packages.qcengine
- python39Packages.uncertainties

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
