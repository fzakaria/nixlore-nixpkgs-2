From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: detect conflicts of version early
Date: Tue, 24 Jan 2023 12:17:09 +0000
Message-ID: <205646.c1401844048@nixpkgs.nixlore.dev>
In-Reply-To: <205646@nixpkgs.nixlore.dev>
References: <205646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205646#issuecomment-1401844048
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone run a nixpkgs-review to see if we already have regressions?

@SuperSandro2000 

2 packages failed to build:
alt-ergo glsurf

189 packages built:
abella acgtk anders beluga coccinelle comby compcert coq coqPackages.Cheerios coqPackages.CoLoR coqPackages.HoTT coqPackages.ITree coqPackages.InfSeqExt coqPackages.LibHyps coqPackages.QuickChick coqPackages.StructTact coqPackages.VST coqPackages.Verdi coqPackages.aac-tactics coqPackages.addition-chains coqPackages.autosubst coqPackages.bignums coqPackages.category-theory coqPackages.ceres coqPackages.coq-bits coqPackages.coq-elpi coqPackages.coq-ext-lib coqPackages.coq-record-update coqPackages.coqeal coqPackages.coqide coqPackages.coqprime coqPackages.coquelicot coqPackages.corn coqPackages.deriving coqPackages.dpdgraph coqPackages.equations coqPackages.extructures coqPackages.flocq coqPackages.fourcolor coqPackages.gaia coqPackages.gaia-hydras coqPackages.gappalib coqPackages.goedel coqPackages.graph-theory coqPackages.hierarchy-builder coqPackages.hydra-battles coqPackages.interval coqPackages.iris coqPackages.itauto coqPackages.math-classes coqPackages.mathcomp coqPackages.mathcomp-abel coqPackages.mathcomp-algebra coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathcomp-bigenough coqPackages.mathcomp-character coqPackages.mathcomp-classical coqPackages.mathcomp-field coqPackages.mathcomp-fingroup coqPackages.mathcomp-finmap coqPackages.mathcomp-real-closed coqPackages.mathcomp-solvable coqPackages.ssreflect coqPackages.mathcomp-tarjan coqPackages.mathcomp-word coqPackages.mathcomp-zify coqPackages.metacoq coqPackages.metacoq-erasure coqPackages.metacoq-pcuic coqPackages.metacoq-safechecker coqPackages.metacoq-template-coq coqPackages.metalib coqPackages.multinomials coqPackages.odd-order coqPackages.paco coqPackages.paramcoq coqPackages.parsec coqPackages.pocklington coqPackages.reglang coqPackages.relation-algebra coqPackages.semantics coqPackages.serapi coqPackages.simple-io coqPackages.stdpp coqPackages.tlc coqPackages.topology coqPackages.trakt coqPackages.zorns-lemma coq_8_10 coq_8_11 coq_8_12 coq_8_13 coq_8_14 coq_8_15 coq_8_5 coq_8_6 coq_8_7 coq_8_8 coq_8_9 csvtool cubicle cvehound diffoscope dot-merlin-reader dune-release dune_1 dune_2 dune_3 easycrypt eff flitter flow framac fstar google-drive-ocamlfuse guestfs-tools haxe haxePackages.format haxePackages.heaps haxePackages.hlopenal haxePackages.hlsdl hxcpp haxePackages.hxcs haxePackages.hxjava haxePackages.hxnodejs_4 haxe_3_2 haxe_3_4 haxe_4_0 haxe_4_1 heptagon hevea hol_light ikos jackline jasmin-compiler leo2 libbap libguestfs ligo liquidsoap mldonkey monotoneViz obelisk obliv-c ocaml-crunch ocaml-top ocamlformat ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0 ocamlformat_0_22_4 ocamlformat_0_23_0 ocsigen-i18n opa opaline opam-installer opam2json orpie ott patdiff prooftree proverif python310Packages.bap python310Packages.guestfs python39Packages.bap python39Packages.guestfs reason rml satallax satysfi sawjap sgx-psw sgx-sdk sgx-ssl sks soupault spark2014 stog unison usync vagrant virt-top vscode-extensions.chenglou92.rescript-vscode wasm wayland-proxy-virtwl why3 wyrd
