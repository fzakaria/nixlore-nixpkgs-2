From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2020 18:13:01 +0000
Message-ID: <102671.c721891700@nixpkgs.nixlore.dev>
In-Reply-To: <102671@nixpkgs.nixlore.dev>
References: <102671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102671#issuecomment-721891700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102671` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- liquidsoap
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs

  5 packages failed to build:

- libbap
- orpie
- python27Packages.bap
- python37Packages.bap
- python38Packages.bap

  29 packages built:

- acgtk
- alt-ergo
- beluga
- dot-merlin-reader
- dune
- dune-release
- eff
- flow
- framac
- fstar
- jackline
- ocaml-crunch
- ocaml-top
- ocamlformat (ocamlformat_0_15_0)
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- opa
- opaline
- ott
- patdiff
- reason
- satysfi
- stog
- why3

python3Packages.bap and libbap
```
==============================================================================
Error: ocaml-fileutils:1:FileUtil:0:Test.

File "/private/tmp/nix-build-ocaml4.07.1-fileutils-0.5.3.drv-0/ocaml-fileutils-0.5.3/_build/oUnit-ocaml-fileutils-oxygen.local#02.log", line 241, characters 1-1:
Error: ocaml-fileutils:1:FileUtil:0:Test (in the log).

Raised at file "src/lib/ounit2/advanced/oUnitAssert.ml", line 45, characters 8-27
Called from file "src/lib/ounit2/advanced/oUnitTest.ml", line 130, characters 16-22
Re-raised at file "src/lib/ounit2/advanced/oUnitTest.ml", line 135, characters 12-13
Called from file "src/lib/ounit2/advanced/oUnitTest.ml", line 267, characters 4-23

Test Is_owned_by_group_ID on /private/tmp/nix-build-ocaml4.07.1-fileutils-0.5.3.drv-0/ounit-c6fc0f-oxygen.local#02.dir
------------------------------------------------------------------------------
Ran: 257 tests in: 0.37 seconds.
FAILED: Cases: 257 Tried: 257 Errors: 0 Failures: 1 Skip:  0 Todo: 0 Timeouts: 0.
W: Test 'main' fails: Command '/private/tmp/nix-build-ocaml4.07.1-fileutils-0.5.3.drv-0/ocaml-fileutils-0.5.3/_build/test/test.byte' terminated with error code 1
E: Failure("Tests had a 100.00% failure rate")
make: *** [Makefile:36: test] Error 1
builder for '/nix/store/f250ip45alswmr3fwy0k4v3fj1q7wmzy-ocaml4.07.1-fileutils-0.5.3.drv' failed with exit code 2
cannot build derivation '/nix/store/6q21kp7s1k96k80yxyfiyi7gcjysr900-ocaml4.07.1-bap-2.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r29r394kmziwing1jdxppkcm23bcsfg5-libbap-master-2019-11-15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r29r394kmziwing1jdxppkcm23bcsfg5-libbap-master-2019-11-15.drv' failed
```
orpie build fixed by #102814
