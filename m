From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Tue, 30 Mar 2021 14:40:05 +0000
Message-ID: <118066.c810317529@nixpkgs.nixlore.dev>
In-Reply-To: <118066@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#issuecomment-810317529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118066` at c2344a44 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- hhvm

  53 packages skipped due to time constraints:

- abella
- beluga
- coccinelle
- compcert
- coqPackages.contribs.zorns-lemma
- coq_8_10
- coq_8_12
- coq_8_13
- coq_8_5
- coq_8_6
- ...

  36 packages built successfully:

- acgtk
- alt-ergo
- coq_8_11
- dot-merlin-reader
- dune_1
- dune_2
- eff
- google-drive-ocamlfuse
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hevea
- libguestfs
- liquidsoap
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_17_0)
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocsigen-i18n
- opaline
- opam-installer
- reason
- virt-top
- why3

--------

Result of `nixpkgs-review pr 118066` at c2344a44 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- coccinelle
- coq_8_5
- coq_8_6
- cubicle
- haxe_3_2
- haxe_3_4
- libvmi
- mldonkey
- monotoneViz
- obliv-c
- ...

  7 packages failed to build:

- ocamlformat_0_11_0 <https://gist.github.com/18935d618b030a9c2e3dbe47299724a3>
- ocamlformat_0_12 <https://gist.github.com/3d766bf0915e8722aac028013da4ce2f>
- ocamlformat_0_13_0 <https://gist.github.com/e49ac1361e0db1a9e0daf0f23d4ebbf0>
- ocamlformat_0_14_0 <https://gist.github.com/bf5dee3cd05aab0ae69f0e37dcb11e31>
- ocamlformat_0_14_1 <https://gist.github.com/b3b72d18f78c185b6519ae9ff18c4ac1>
- ocamlformat_0_14_2 <https://gist.github.com/f680726f97ef64e35901aaadd33fe97f>
- stog <https://gist.github.com/19841acfbf1d3454fd4a6db0284244b9>

  26 packages skipped due to time constraints:

- abella
- coqPackages.contribs.zorns-lemma
- coq_8_10
- coq_8_11
- coq_8_12
- coq_8_13
- coq_8_7
- coq_8_8
- coq_8_9
- flow
- ...

  33 packages built successfully:

- acgtk
- alt-ergo
- beluga
- dot-merlin-reader
- dune-release
- dune_1
- dune_2
- eff
- fstar
- google-drive-ocamlfuse
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- hevea
- libguestfs
- liquidsoap
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_17_0)
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- opaline
- opam-installer
- orpie
- patdiff
- reason
- satysfi
- virt-top

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
