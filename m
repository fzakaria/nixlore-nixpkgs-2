From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Thu, 24 Feb 2022 17:01:07 +0000
Message-ID: <161111.c1050063519@nixpkgs.nixlore.dev>
In-Reply-To: <161111@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#issuecomment-1050063519
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review output:

93 packages updated:
coq coq coq coq coq coq coq coq coq coq coq coq coq coq8.13-aac-tactics coq8.13-addition-chains coq8.13-autosubst coq8.13-bignums coq8.13-category-theory coq8.13-ceres coq8.13-cheerios coq8.13-color coq8.13-compcert coq8.13-compcert coq8.13-coq-bits coq8.13-coq-ext-lib coq8.13-coq-record-update coq8.13-CoqEAL coq8.13-coqhammer coq8.13-coqprime coq8.13-coqtail-math coq8.13-coquelicot coq8.13-corn coq8.13-deriving coq8.13-dpdgraph coq8.13-elpi coq8.13-equations coq8.13-extructures coq8.13-flocq coq8.13-fourcolor coq8.13-gaia coq8.13-gaia-hydras coq8.13-gappalib coq8.13-goedel coq8.13-graph-theory coq8.13-hierarchy-builder coq8.13-hydra-battles coq8.13-InfSeqExt coq8.13-InteractionTrees coq8.13-interval coq8.13-iris coq8.13-itauto coq8.13-LibHyps coq8.13-math-classes coq8.13-mathcomp-algebra coq8.13-mathcomp-all coq8.13-mathcomp-character coq8.13-mathcomp-field coq8.13-mathcomp-fingroup coq8.13-mathcomp-solvable coq8.13-mathcomp-ssreflect coq8.13-mathcomp1.14-abel coq8.13-mathcomp1.14-analysis coq8.13-mathcomp1.14-bigenough coq8.13-mathcomp1.14-finmap coq8.13-mathcomp1.14-multinomials coq8.13-mathcomp1.14-real-closed coq8.13-mathcomp1.14-tarjan coq8.13-mathcomp1.14-word coq8.13-mathcomp1.14-zify coq8.13-metalib coq8.13-odd-order coq8.13-paco coq8.13-paramcoq coq8.13-parsec coq8.13-pocklington coq8.13-QuickChick coq8.13-reglang coq8.13-relation-algebra coq8.13-semantics coq8.13-serapi coq8.13-simple-io coq8.13-smpl coq8.13-stdpp coq8.13-StructTact coq8.13-tlc coq8.13-topology coq8.13-verdi coq8.13-VST coq8.13-zorns-lemma frama-c ocaml4.12.0-ligo satallax why3

91 packages built:
compcert coq coqPackages.Cheerios coqPackages.CoLoR coqPackages.ITree coqPackages.InfSeqExt coqPackages.LibHyps coqPackages.QuickChick coqPackages.StructTact coqPackages.VST coqPackages.Verdi coqPackages.aac-tactics coqPackages.addition-chains coqPackages.autosubst coqPackages.bignums coqPackages.category-theory coqPackages.ceres coqPackages.compcert coqPackages.coq-bits coqPackages.coq-elpi coqPackages.coq-ext-lib coqPackages.coq-record-update coqPackages.coqeal coqPackages.coqhammer coqPackages.coqprime coqPackages.coqtail-math coqPackages.coquelicot coqPackages.corn coqPackages.deriving coqPackages.dpdgraph coqPackages.equations coqPackages.extructures coqPackages.flocq coqPackages.fourcolor coqPackages.gaia coqPackages.gaia-hydras coqPackages.gappalib coqPackages.goedel coqPackages.graph-theory coqPackages.hierarchy-builder coqPackages.hydra-battles coqPackages.interval coqPackages.iris coqPackages.itauto coqPackages.math-classes coqPackages.mathcomp coqPackages.mathcomp-abel coqPackages.mathcomp-algebra coqPackages.mathcomp-analysis coqPackages.mathcomp-bigenough coqPackages.mathcomp-character coqPackages.mathcomp-field coqPackages.mathcomp-fingroup coqPackages.mathcomp-finmap coqPackages.mathcomp-real-closed coqPackages.mathcomp-solvable coqPackages.mathcomp-ssreflect coqPackages.mathcomp-tarjan coqPackages.mathcomp-word coqPackages.mathcomp-zify coqPackages.metalib coqPackages.multinomials coqPackages.odd-order coqPackages.paco coqPackages.paramcoq coqPackages.parsec coqPackages.pocklington coqPackages.reglang coqPackages.relation-algebra coqPackages.semantics coqPackages.serapi coqPackages.simple-io coqPackages.smpl coqPackages.stdpp coqPackages.tlc coqPackages.topology coqPackages.zorns-lemma coq_8_10 coq_8_11 coq_8_12 coq_8_14 coq_8_15 coq_8_5 coq_8_6 coq_8_7 coq_8_8 coq_8_9 framac ligo satallax why3

Not sure why there is a difference in the packages built since there are not failures...
