From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyDesktopItems: fix handling of plain paths
Date: Wed, 17 Nov 2021 01:40:09 +0000
Message-ID: <140911.c971056777@nixpkgs.nixlore.dev>
In-Reply-To: <140911@nixpkgs.nixlore.dev>
References: <140911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140911#issuecomment-971056777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 140911` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- mindustry
- mindustry-wayland

  2 packages failed to build and already failed to build on hydra master:

- bisq-desktop: log was empty
- dbeaver: log was empty

  78 packages failed to build and are new build failures:

- aether: log was empty
- compcert: log was empty
- (coqPackages.compcert): log was empty
- coqPackages.Cheerios: log was empty
- coqPackages.CoLoR: log was empty
- coqPackages.ITree: log was empty
- coqPackages.InfSeqExt: log was empty
- coqPackages.QuickChick: log was empty
- coqPackages.VST: log was empty
- coqPackages.Verdi: log was empty
- coqPackages.aac-tactics: log was empty
- coqPackages.addition-chains: log was empty
- coqPackages.autosubst: log was empty
- coqPackages.category-theory: log was empty
- coqPackages.coq-bits: log was empty
- coqPackages.coq-ext-lib: log was empty
- coqPackages.coqeal: log was empty
- coqPackages.coqprime: log was empty
- coqPackages.coqtail-math: log was empty
- coqPackages.coquelicot: log was empty
- coqPackages.corn: log was empty
- coqPackages.flocq: log was empty
- coqPackages.fourcolor: log was empty
- coqPackages.gaia: log was empty
- coqPackages.gappalib: log was empty
- coqPackages.goedel: log was empty
- coqPackages.graph-theory: log was empty
- coqPackages.hierarchy-builder: log was empty
- coqPackages.interval: log was empty
- coqPackages.iris: log was empty
- coqPackages.itauto: log was empty
- coqPackages.mathcomp: log was empty
- coqPackages.mathcomp-abel: log was empty
- coqPackages.mathcomp-algebra: log was empty
- coqPackages.mathcomp-analysis: log was empty
- coqPackages.mathcomp-bigenough: log was empty
- coqPackages.mathcomp-character: log was empty
- coqPackages.mathcomp-field: log was empty
- coqPackages.mathcomp-fingroup: log was empty
- coqPackages.mathcomp-finmap: log was empty
- coqPackages.mathcomp-real-closed: log was empty
- coqPackages.mathcomp-solvable: log was empty
- coqPackages.ssreflect: log was empty
- (coqPackages.mathcomp-ssreflect): log was empty
- coqPackages.mathcomp-zify: log was empty
- coqPackages.multinomials: log was empty
- coqPackages.odd-order: log was empty
- coqPackages.paco: log was empty
- coqPackages.parsec: log was empty
- coqPackages.pocklington: log was empty
- coqPackages.reglang: log was empty
- coqPackages.relation-algebra: log was empty
- coqPackages.semantics: log was empty
- coqPackages.serapi: log was empty
- coqPackages.simple-io: log was empty
- coqPackages.topology: log was empty
- coqPackages.zorns-lemma: log was empty
- coq_8_12: log was empty
- coq_8_5: log was empty
- coq_8_7: log was empty
- coq_8_9: log was empty
- deltachat-desktop: log was empty
- emuflight-configurator: log was empty
- fish-fillets-ng: log was empty
- framac: log was empty
- hdfview: log was empty
- minecraft: log was empty
- oh-my-git: log was empty
- opentabletdriver: log was empty
- prusa-slicer: log was empty
- snapdragon-profiler: log was empty
- softmaker-office: log was empty
- starsector: log was empty
- stm32cubemx: log was empty
- super-slicer-staging: log was empty
- unciv: log was empty
- vintagestory: log was empty
- why3: log was empty

65 packages built:

- abuse
- agi
- antimony
- ballerburg
- copyDesktopItems
- coq (coqPackages.coq ,coq_8_13)
- coqPackages.StructTact
- coqPackages.bignums
- coqPackages.ceres
- coqPackages.coq-elpi
- coqPackages.coqhammer
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.hydra-battles
- coqPackages.math-classes
- coqPackages.metalib
- coqPackages.paramcoq
- coqPackages.stdpp
- coqPackages.tlc
- coq_8_10
- coq_8_11
- coq_8_6
- coq_8_8
- dhewm3
- dirdiff
- ecwolf
- free42
- freedroid
- freeoffice
- frozen-bubble
- gkrellm
- gnujump
- goattracker
- goattracker-stereo
- gzdoom
- helvum
- imagej
- jd-gui
- jdiskreport
- jquake
- logisim
- logisim-evolution
- lsd2dsl
- mars-mips
- mikutter
- noisetorch
- openboard
- opentrack
- premid
- protege-distribution
- quakespasm
- rott
- rott-shareware
- satallax
- sdlpop
- sharedown
- super-slicer
- timeline
- trenchbroom
- unison
- unvanquished
- usync
- weylus
- xbill
- xcolor

---

failures where due to networking issues on my side. Rebuild and everything worked fine.
