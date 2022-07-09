From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Split out CoqIDE by default when Coq >= 8.14.
Date: Sat, 09 Jul 2022 14:17:01 +0000
Message-ID: <180385.c1179552124@nixpkgs.nixlore.dev>
In-Reply-To: <180385@nixpkgs.nixlore.dev>
References: <180385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180385#issuecomment-1179552124
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review output:

```
85 packages built:
compcert coq coqPackages.Cheerios coqPackages.CoLoR coqPackages.ITree coqPackages.InfSeqExt coqPackages.LibHyps coqPackages.QuickChick coqPackages.StructTact coqPackages.VST coqPackages.Verdi coqPackages.aac-tactics coqPackages.addition-chains coqPackages.autosubst coqPackages.bignums coqPackages.category-theory coqPackages.ceres coqPackages.coq-bits coqPackages.coq-elpi coqPackages.coq-ext-lib coqPackages.coq-record-update coqPackages.coqeal coqPackages.coqhammer coqPackages.coqide coqPackages.coqprime coqPackages.coqtail-math coqPackages.coquelicot coqPackages.corn coqPackages.deriving coqPackages.dpdgraph coqPackages.equations coqPackages.extructures coqPackages.flocq coqPackages.fourcolor coqPackages.gaia coqPackages.gaia-hydras coqPackages.gappalib coqPackages.goedel coqPackages.graph-theory coqPackages.hierarchy-builder coqPackages.hydra-battles coqPackages.interval coqPackages.iris coqPackages.itauto coqPackages.math-classes coqPackages.mathcomp coqPackages.mathcomp-abel coqPackages.mathcomp-algebra coqPackages.mathcomp-analysis coqPackages.mathcomp-bigenough coqPackages.mathcomp-character coqPackages.mathcomp-field coqPackages.mathcomp-fingroup coqPackages.mathcomp-finmap coqPackages.mathcomp-real-closed coqPackages.mathcomp-solvable coqPackages.mathcomp-ssreflect coqPackages.mathcomp-tarjan coqPackages.mathcomp-word coqPackages.mathcomp-zify coqPackages.metalib coqPackages.multinomials coqPackages.odd-order coqPackages.paco coqPackages.paramcoq coqPackages.parsec coqPackages.pocklington coqPackages.reglang coqPackages.relation-algebra coqPackages.semantics coqPackages.serapi coqPackages.simple-io coqPackages.smpl coqPackages.stdpp coqPackages.tlc coqPackages.topology coqPackages.trakt coqPackages.zorns-lemma coq_8_14 coq_8_16 easycrypt framac ligo satallax why3
```

> I don’t know if you’ve seen this message, but it might be relevant:
> 
> > share/applications/coqide.desktop: hint: value "Development;Science;Math;IDE;GTK" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu

Yes, I have, though I copied this directly from what is currently in the `coq` derivation. So I guess the problem was introduced with #138072 (cc @ncfavier).
