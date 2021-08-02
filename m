From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Mon, 02 Aug 2021 22:12:40 +0000
Message-ID: <132449.c891368735@nixpkgs.nixlore.dev>
In-Reply-To: <132449@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#issuecomment-891368735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132449` at eb614d67 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- jackline <https://gist.github.com/fcff752e85cd43b28bfaf49703515a82>
- ocamlformat_0_11_0 <https://gist.github.com/9c587d785cfccad5cc2b10adad35fe6f>
- ocamlformat_0_12 <https://gist.github.com/713698ab623464008f623dce78440265>
- ocamlformat_0_13_0 <https://gist.github.com/3e9283ce4d6522bc6f1e1842976e4793>
- ocamlformat_0_14_0 <https://gist.github.com/59c905d17232910159f3aea5eec26a53>
- ocamlformat_0_14_1 <https://gist.github.com/658f3620562213125e691bf083111e3c>
- ocamlformat_0_14_2 <https://gist.github.com/55fe00285edb97a4389c9b693f475be0>
- stog <https://gist.github.com/b54234a575f29d9f1cbc46ccb04362f2>

  2 packages skipped due to time constraints:

- flow
- rstudio

  96 packages built successfully:

- acgtk
- activemq
- aspellDicts.en-computers
- aspellDicts.en-science
- avr8burnomat
- beluga
- comby
- coqPackages.coq-elpi
- coqPackages.graph-theory
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-analysis
- dune-release
- eff
- framac
- fstar
- google-drive-ocamlfuse
- haskellPackages.miniball
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hunspellDicts.de-at (hunspellDicts.de_AT)
- hunspellDicts.de-ch (hunspellDicts.de_CH)
- hunspellDicts.de-de (hunspellDicts.de_DE)
- hunspellDicts.en-au (hunspellDicts.en_AU)
- hunspellDicts.en-au-large (hunspellDicts.en_AU-large)
- hunspellDicts.en-ca (hunspellDicts.en_CA)
- hunspellDicts.en-ca-large (hunspellDicts.en_CA-large)
- hunspellDicts.en-gb-ise (hunspellDicts.en_GB-ise)
- hunspellDicts.en-gb-ize (hunspellDicts.en_GB-ize)
- hunspellDicts.en-gb-large (hunspellDicts.en_GB-large)
- hunspellDicts.en-us (hunspellDicts.en_US)
- hunspellDicts.en-us-large (hunspellDicts.en_US-large)
- hunspellDicts.es-any (hunspellDicts.es_ANY)
- hunspellDicts.es-ar (hunspellDicts.es_AR)
- hunspellDicts.es-bo (hunspellDicts.es_BO)
- hunspellDicts.es-cl (hunspellDicts.es_CL)
- hunspellDicts.es-co (hunspellDicts.es_CO)
- hunspellDicts.es-cr (hunspellDicts.es_CR)
- hunspellDicts.es-cu (hunspellDicts.es_CU)
- hunspellDicts.es-do (hunspellDicts.es_DO)
- hunspellDicts.es-ec (hunspellDicts.es_EC)
- hunspellDicts.es-es (hunspellDicts.es_ES)
- hunspellDicts.es-gt (hunspellDicts.es_GT)
- hunspellDicts.es-hn (hunspellDicts.es_HN)
- hunspellDicts.es-mx (hunspellDicts.es_MX)
- hunspellDicts.es-ni (hunspellDicts.es_NI)
- hunspellDicts.es-pa (hunspellDicts.es_PA)
- hunspellDicts.es-pe (hunspellDicts.es_PE)
- hunspellDicts.es-pr (hunspellDicts.es_PR)
- hunspellDicts.es-py (hunspellDicts.es_PY)
- hunspellDicts.es-sv (hunspellDicts.es_SV)
- hunspellDicts.es-uy (hunspellDicts.es_UY)
- hunspellDicts.es-ve (hunspellDicts.es_VE)
- hunspellDicts.eu-es (hunspellDicts.eu_ES)
- hunspellDicts.fr-any
- hunspellDicts.fr-classique
- hunspellDicts.fr-moderne
- hunspellDicts.fr-reforme1990
- hunspellDicts.it-it (hunspellDicts.it_IT)
- hunspellDicts.sv-fi (hunspellDicts.sv_FI)
- hunspellDicts.sv-se (hunspellDicts.sv_SE)
- keycloak
- libbap
- libguestfs
- liquibase
- liquidsoap
- miniball
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_19_0)
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0
- ocamlformat_0_18_0
- opam-installer
- patdiff
- postgresql_jdbc
- python38Packages.bap
- python38Packages.guestfs
- python39Packages.bap
- python39Packages.guestfs
- reason
- retext
- satysfi
- squirrel-sql
- vagrant
- virt-top
- wayland-proxy-virtwl
- why3

  14 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/hunspell/dictionaries.nix:80:7:
```
   |
80 |       meta = with lib; {
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:205:7:
```
    |
205 |       installPhase = ''
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/miniball/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/java-modules/postgresql_jdbc/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/misc/avr8-burn-omat/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:220:9:
```
    |
220 |         license = licenses.gpl2;
    |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:87:9:
```
   |
87 |         license = licenses.lgpl3;
   |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:95:7:
```
   |
95 |       installPhase = ''
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/miniball/default.nix:22:5:
```
   |
22 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/misc/avr8-burn-omat/default.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/misc/avr8-burn-omat/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:179:9:
```
    |
179 |         license = licenses.gpl3;
    |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/apache-activemq/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/apache-activemq/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132449` at 10edf410 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- flow
- rstudio
- rstudioWrapper

  106 packages built successfully:

- acgtk
- activemq
- aspellDicts.en-computers
- aspellDicts.en-science
- avr8burnomat
- beluga
- comby
- coqPackages.coq-elpi
- coqPackages.graph-theory
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-analysis
- diffoscope
- dune-release
- eff
- framac
- fstar
- google-drive-ocamlfuse
- haskellPackages.miniball
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hunspellDicts.de-at (hunspellDicts.de_AT)
- hunspellDicts.de-ch (hunspellDicts.de_CH)
- hunspellDicts.de-de (hunspellDicts.de_DE)
- hunspellDicts.en-au (hunspellDicts.en_AU)
- hunspellDicts.en-au-large (hunspellDicts.en_AU-large)
- hunspellDicts.en-ca (hunspellDicts.en_CA)
- hunspellDicts.en-ca-large (hunspellDicts.en_CA-large)
- hunspellDicts.en-gb-ise (hunspellDicts.en_GB-ise)
- hunspellDicts.en-gb-ize (hunspellDicts.en_GB-ize)
- hunspellDicts.en-gb-large (hunspellDicts.en_GB-large)
- hunspellDicts.en-us (hunspellDicts.en_US)
- hunspellDicts.en-us-large (hunspellDicts.en_US-large)
- hunspellDicts.es-any (hunspellDicts.es_ANY)
- hunspellDicts.es-ar (hunspellDicts.es_AR)
- hunspellDicts.es-bo (hunspellDicts.es_BO)
- hunspellDicts.es-cl (hunspellDicts.es_CL)
- hunspellDicts.es-co (hunspellDicts.es_CO)
- hunspellDicts.es-cr (hunspellDicts.es_CR)
- hunspellDicts.es-cu (hunspellDicts.es_CU)
- hunspellDicts.es-do (hunspellDicts.es_DO)
- hunspellDicts.es-ec (hunspellDicts.es_EC)
- hunspellDicts.es-es (hunspellDicts.es_ES)
- hunspellDicts.es-gt (hunspellDicts.es_GT)
- hunspellDicts.es-hn (hunspellDicts.es_HN)
- hunspellDicts.es-mx (hunspellDicts.es_MX)
- hunspellDicts.es-ni (hunspellDicts.es_NI)
- hunspellDicts.es-pa (hunspellDicts.es_PA)
- hunspellDicts.es-pe (hunspellDicts.es_PE)
- hunspellDicts.es-pr (hunspellDicts.es_PR)
- hunspellDicts.es-py (hunspellDicts.es_PY)
- hunspellDicts.es-sv (hunspellDicts.es_SV)
- hunspellDicts.es-uy (hunspellDicts.es_UY)
- hunspellDicts.es-ve (hunspellDicts.es_VE)
- hunspellDicts.eu-es (hunspellDicts.eu_ES)
- hunspellDicts.fr-any
- hunspellDicts.fr-classique
- hunspellDicts.fr-moderne
- hunspellDicts.fr-reforme1990
- hunspellDicts.it-it (hunspellDicts.it_IT)
- hunspellDicts.sv-fi (hunspellDicts.sv_FI)
- hunspellDicts.sv-se (hunspellDicts.sv_SE)
- ibus-engines.typing-booster
- jackline
- keycloak
- libbap
- libguestfs
- liquibase
- liquidsoap
- miniball
- obelisk
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_19_0)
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
- ocamlformat_0_17_0
- ocamlformat_0_18_0
- opam-installer
- patdiff
- postgresql_jdbc
- python38Packages.bap
- python38Packages.guestfs
- python39Packages.bap
- python39Packages.guestfs
- reason
- retext
- satysfi
- squirrel-sql
- stog
- vagrant
- virt-top
- wayland-proxy-virtwl
- why3

  31 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/aspell/dictionaries.nix:50:7:
```
   |
50 |       meta = {
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:58:7:
```
   |
58 |       buildPhase = ''
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/aspell/dictionaries.nix:933:5:
```
    |
933 |     buildPhase = ''
    |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/hunspell/dictionaries.nix:50:7:
```
   |
50 |       patchPhase = ''
   |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/hunspell/dictionaries.nix:80:7:
```
   |
80 |       meta = with lib; {
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:95:7:
```
   |
95 |       installPhase = ''
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/aspell/dictionaries.nix:909:5:
```
    |
909 |     buildPhase = "cat $src | aspell-affix en-computers --dont-validate-words --lang=en";
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/aspell/dictionaries.nix:44:7:
```
   |
44 |       buildInputs = [aspell which];
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:87:9:
```
   |
87 |         license = licenses.lgpl3;
   |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/misc/avr8-burn-omat/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/misc/avr8-burn-omat/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/misc/avr8-burn-omat/default.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:220:9:
```
    |
220 |         license = licenses.gpl2;
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:205:7:
```
    |
205 |       installPhase = ''
    |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:179:9:
```
    |
179 |         license = licenses.gpl3;
    |         ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:49:7:
```
   |
49 |       buildInputs = [ bash coreutils which zip ];
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/miniball/default.nix:22:5:
```
   |
22 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/java-modules/postgresql_jdbc/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:44:9:
```
   |
44 |         license = with licenses; [ gpl3 lgpl3 mpl11 ];
   |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/apache-activemq/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/libraries/aspell/dictionaries.nix:50:7:
```
   |
50 |       meta = {
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/miniball/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:255:9:
```
    |
255 |         license = with licenses; [ gpl2 gpl3 ];
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/aspell/dictionaries.nix:910:5:
```
    |
910 |     installPhase = "aspell-install en-computers";
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:49:7:
```
   |
49 |       buildInputs = [ bash coreutils which zip ];
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/aspell/dictionaries.nix:937:5:
```
    |
937 |     installPhase = "aspell-install en_US-science en_GB-science";
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:44:9:
```
   |
44 |         license = with licenses; [ gpl3 lgpl3 mpl11 ];
   |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/hunspell/dictionaries.nix:255:9:
```
    |
255 |         license = with licenses; [ gpl2 gpl3 ];
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:239:7:
```
    |
239 |       installPhase = ''
    |       ^
```
- warning: unused-argument

Unused argument: `fullName`.
Near pkgs/development/libraries/aspell/dictionaries.nix:58:35:
```
   |
58 |     {language, version, filename, fullName, sha256, ...}@args:
   |                                   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/apache-activemq/default.nix:12:3:
```
   |
12 |   installPhase = ''
   |   ^
```
