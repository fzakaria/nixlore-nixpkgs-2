From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] python3Packages.pydantic: 1.8.1 -> 1.8.2, python3Packages.fastapi: 0.65.0 -> 0.65.2
Date: Sat, 26 Jun 2021 13:04:05 +0000
Message-ID: <128184.c868998201@nixpkgs.nixlore.dev>
In-Reply-To: <128184@nixpkgs.nixlore.dev>
References: <128184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128184#issuecomment-868998201
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128184` at 6d033031 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.thinc

  5 packages failed to build:

- python38Packages.dftfit <https://gist.github.com/6aac4185a70a3453b0cbd2d10f7f942f>
- python38Packages.lammps-cython <https://gist.github.com/94c928ab81f8a8d1ced5691e83fd166d>
- python38Packages.pymatgen-lammps <https://gist.github.com/f344a18cc2d1bc00976bb19f9e2173cd>
- python39Packages.lammps-cython <https://gist.github.com/6d893d77c417251bf76273e20901f7b4>
- python39Packages.pymatgen-lammps <https://gist.github.com/a14fa7d7bc7dbad4a80fa20a0d9cab13>

  2 packages skipped due to time constraints:

- python38Packages.sumo
- python39Packages.sumo

  18 packages built successfully:

- dyndnsc
- nimbo
- python38Packages.castepxbin
- python38Packages.dependency-injector
- python38Packages.fastapi
- python38Packages.hypothesis-auto
- python38Packages.json-logging
- python38Packages.monty
- python38Packages.pydantic
- python38Packages.pymatgen
- python39Packages.castepxbin
- python39Packages.dependency-injector
- python39Packages.fastapi
- python39Packages.hypothesis-auto
- python39Packages.json-logging
- python39Packages.monty
- python39Packages.pydantic
- python39Packages.pymatgen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128184` at 6d033031 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.dftfit <https://gist.github.com/fda918d8f134f8231c255e057f823dd2>
- python38Packages.lammps-cython <https://gist.github.com/40cdc2d94e0a548ed785ad1ba32f0cf5>
- python38Packages.pymatgen-lammps <https://gist.github.com/50267d0478364710ab9b07edf4a30ac0>
- python38Packages.textacy <https://gist.github.com/d3275474566ab55b5c33951d37a9d58d>
- python39Packages.lammps-cython <https://gist.github.com/dc735b3d2aa7940dedb52fa1b85bbfdd>
- python39Packages.pymatgen-lammps <https://gist.github.com/666e4a70692db79c29457ab3f76df993>

  2 packages skipped due to time constraints:

- python38Packages.sumo
- python39Packages.sumo

  22 packages built successfully:

- dyndnsc
- nimbo
- python38Packages.castepxbin
- python38Packages.dependency-injector
- python38Packages.fastapi
- python38Packages.hypothesis-auto
- python38Packages.json-logging
- python38Packages.monty
- python38Packages.pydantic
- python38Packages.pymatgen
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.thinc
- python39Packages.castepxbin
- python39Packages.dependency-injector
- python39Packages.fastapi
- python39Packages.hypothesis-auto
- python39Packages.json-logging
- python39Packages.monty
- python39Packages.pydantic
- python39Packages.pymatgen
- python39Packages.thinc

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
