From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/coq-packages: remove dontDistribute
Date: Sun, 02 May 2021 16:30:44 +0000
Message-ID: <121515.c830835401@nixpkgs.nixlore.dev>
In-Reply-To: <121515@nixpkgs.nixlore.dev>
References: <121515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121515#issuecomment-830835401
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121515` at 29c36446 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- satallax

  48 packages built successfully:

- coq (coqPackages.coq)
- coqPackages.Cheerios
- coqPackages.ITree
- coqPackages.InfSeqExt
- coqPackages.QuickChick
- coqPackages.StructTact
- coqPackages.Verdi
- coqPackages.bignums
- coqPackages.coq-bits
- coqPackages.coq-elpi
- coqPackages.coq-ext-lib
- coqPackages.coqeal
- coqPackages.coqhammer
- coqPackages.coqprime
- coqPackages.coqtail-math
- coqPackages.coquelicot
- coqPackages.corn
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.flocq
- coqPackages.fourcolor
- coqPackages.gappalib
- coqPackages.hierarchy-builder
- coqPackages.interval
- coqPackages.iris
- coqPackages.math-classes
- coqPackages.mathcomp
- coqPackages.mathcomp-abel
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-character
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-solvable
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.metalib
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.paco
- coqPackages.paramcoq
- coqPackages.simple-io
- coqPackages.stdpp
- coqPackages.tlc
- framac
- why3

--------

Result of `nixpkgs-review pr 121515` at 29c36446 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- compcert <https://gist.github.com/bfe000d677a237daac938d0bc7089373>

  49 packages built successfully:

- coq (coqPackages.coq)
- coqPackages.Cheerios
- coqPackages.ITree
- coqPackages.InfSeqExt
- coqPackages.QuickChick
- coqPackages.StructTact
- coqPackages.Verdi
- coqPackages.bignums
- coqPackages.coq-bits
- coqPackages.coq-elpi
- coqPackages.coq-ext-lib
- coqPackages.coqeal
- coqPackages.coqhammer
- coqPackages.coqprime
- coqPackages.coqtail-math
- coqPackages.coquelicot
- coqPackages.corn
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.flocq
- coqPackages.fourcolor
- coqPackages.gappalib
- coqPackages.hierarchy-builder
- coqPackages.interval
- coqPackages.iris
- coqPackages.math-classes
- coqPackages.mathcomp
- coqPackages.mathcomp-abel
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-character
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-solvable
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.metalib
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.paco
- coqPackages.paramcoq
- coqPackages.simple-io
- coqPackages.stdpp
- coqPackages.tlc
- framac
- satallax
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
