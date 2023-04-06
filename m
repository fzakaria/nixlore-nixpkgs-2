From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: add support for -native-compiler yes
Date: Thu, 06 Apr 2023 13:08:25 +0000
Message-ID: <224110.c1499039803@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110#issuecomment-1499039803
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224110` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages failed to build:

- coq_nativePackages.ITree
- coq_nativePackages.coq-ext-lib
- coq_nativePackages.coqeal
- coq_nativePackages.coquelicot
- coq_nativePackages.fourcolor
- coq_nativePackages.interval
- coq_nativePackages.mathcomp
- coq_nativePackages.mathcomp-algebra
- coq_nativePackages.mathcomp-analysis
- coq_nativePackages.mathcomp-bigenough
- coq_nativePackages.mathcomp-character
- coq_nativePackages.mathcomp-classical
- coq_nativePackages.mathcomp-field
- coq_nativePackages.mathcomp-fingroup
- coq_nativePackages.mathcomp-finmap
- coq_nativePackages.mathcomp-real-closed
- coq_nativePackages.mathcomp-solvable
- coq_nativePackages.ssreflect (coq_nativePackages.mathcomp-ssreflect)
- coq_nativePackages.mathcomp-zify
- coq_nativePackages.multinomials
- coq_nativePackages.paco
- coq_nativePackages.pocklington
- coq_nativePackages.stdpp

  124 packages built:

- compcert (coqPackages.compcert)
- compcert.doc (coqPackages.compcert.doc)
- compcert.lib (coqPackages.compcert.lib)
- compcert.man (coqPackages.compcert.man)
- coq (coqPackages.coq ,coq_8_16)
- coqPackages.Cheerios
- coqPackages.CoLoR
- coqPackages.HoTT
- coqPackages.ITree
- coqPackages.InfSeqExt
- coqPackages.LibHyps
- coqPackages.QuickChick
- coqPackages.StructTact
- coqPackages.VST
- coqPackages.Verdi
- coqPackages.aac-tactics
- coqPackages.addition-chains
- coqPackages.autosubst
- coqPackages.bignums
- coqPackages.category-theory
- coqPackages.ceres
- coqPackages.coq-bits
- coqPackages.coq-elpi
- coqPackages.coq-ext-lib
- coqPackages.coq-lsp
- coqPackages.coq-record-update
- coqPackages.coqeal
- coqPackages.coqide
- coqPackages.coqprime
- coqPackages.coquelicot
- coqPackages.corn
- coqPackages.deriving
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.extructures
- coqPackages.flocq
- coqPackages.fourcolor
- coqPackages.gaia
- coqPackages.gaia-hydras
- coqPackages.gappalib
- coqPackages.goedel
- coqPackages.graph-theory
- coqPackages.hierarchy-builder
- coqPackages.hydra-battles
- coqPackages.interval
- coqPackages.iris
- coqPackages.itauto
- coqPackages.math-classes
- coqPackages.mathcomp
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-apery
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-character
- coqPackages.mathcomp-classical
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-solvable
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.mathcomp-tarjan
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.metacoq
- coqPackages.metacoq-erasure
- coqPackages.metacoq-pcuic
- coqPackages.metacoq-safechecker
- coqPackages.metacoq-template-coq
- coqPackages.metalib
- coqPackages.multinomials
- coqPackages.paco
- coqPackages.paramcoq
- coqPackages.parsec
- coqPackages.pocklington
- coqPackages.reglang
- coqPackages.relation-algebra
- coqPackages.semantics
- coqPackages.serapi
- coqPackages.simple-io
- coqPackages.stdpp
- coqPackages.tlc
- coqPackages.topology
- coqPackages.trakt
- coqPackages.zorns-lemma
- coq_8_10
- coq_8_11
- coq_8_12
- coq_8_13
- coq_8_14
- coq_8_15
- coq_8_17
- coq_8_5
- coq_8_6
- coq_8_7
- coq_8_8
- coq_8_9
- coq_native (coq_nativePackages.coq ,coq_native_8_17)
- coq_nativePackages.HoTT
- coq_nativePackages.bignums
- coq_nativePackages.coq-elpi
- coq_nativePackages.coqide
- coq_nativePackages.equations
- coq_nativePackages.flocq
- coq_nativePackages.hierarchy-builder
- coq_nativePackages.paramcoq
- coq_native_8_10
- coq_native_8_11
- coq_native_8_12
- coq_native_8_13
- coq_native_8_14
- coq_native_8_15
- coq_native_8_16
- coq_native_8_5
- coq_native_8_6
- coq_native_8_7
- coq_native_8_8
- coq_native_8_9
- easycrypt
- framac
- ligo
- satallax
- why3
