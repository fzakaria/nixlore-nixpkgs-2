From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.time-invariance-thesis-for-L: init
Date: Wed, 18 May 2022 21:18:53 +0000
Message-ID: <145000.c1130562175@nixpkgs.nixlore.dev>
In-Reply-To: <145000@nixpkgs.nixlore.dev>
References: <145000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145000#issuecomment-1130562175
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CohenCyril @vbgl now stuck on the project building:
```
coq8.12-time-invariance-thesis-for-L> COQC Shared/Libs/PSL/FiniteTypes/FiniteFunction.v
coq8.12-time-invariance-thesis-for-L> COQC Shared/Libs/PSL/FiniteTypes/Arbitrary.v
coq8.12-time-invariance-thesis-for-L> COQC Shared/Libs/PSL/FiniteTypes/DepPairs.v
coq8.12-time-invariance-thesis-for-L> COQC L/Util/L_facts.v
coq8.12-time-invariance-thesis-for-L> COQC L/Complexity/UpToC.v
coq8.12-time-invariance-thesis-for-L> COQC L/AbstractMachines/FlatPro/ProgramsDef.v
coq8.12-time-invariance-thesis-for-L> COQC L/Prelim/LoopSum.v
coq8.12-time-invariance-thesis-for-L> COQC Shared/Libs/PSL/Vectors/VectorDupfree.v
coq8.12-time-invariance-thesis-for-L> COQC L/Util/Subterm.v
coq8.12-time-invariance-thesis-for-L> COQC L/Tactics/LClos.v
coq8.12-time-invariance-thesis-for-L> COQC L/Tactics/Extract.v
coq8.12-time-invariance-thesis-for-L> COQC L/Computability/Seval.v
coq8.12-time-invariance-thesis-for-L> COQC L/Complexity/UpToCNary.v
coq8.12-time-invariance-thesis-for-L> File "./L/Tactics/Extract.v", line 2, characters 41-56:
coq8.12-time-invariance-thesis-for-L> Error: Cannot find a physical path bound to logical path matching suffix
coq8.12-time-invariance-thesis-for-L> Checker and prefix MetaCoq.
coq8.12-time-invariance-thesis-for-L> make[3]: *** [Makefile.coq:716: L/Tactics/Extract.vo] Error 1
coq8.12-time-invariance-thesis-for-L> make[3]: *** Waiting for unfinished jobs....
coq8.12-time-invariance-thesis-for-L> make[2]: *** [Makefile.coq:339: all] Error 2
coq8.12-time-invariance-thesis-for-L> make[2]: Leaving directory '/private/tmp/nix-build-coq8.12-time-invariance-thesis-for-L-8.12.drv-0/source/theories'
coq8.12-time-invariance-thesis-for-L> make[1]: *** [Makefile:3: all] Error 2
coq8.12-time-invariance-thesis-for-L> make[1]: Leaving directory '/private/tmp/nix-build-coq8.12-time-invariance-thesis-for-L-8.12.drv-0/source/theories'
coq8.12-time-invariance-thesis-for-L> make: *** [Makefile:3: all] Error 2
error: builder for '/nix/store/wv2km4jr5z00wad8p2yr7kx5qz0yg6ll-coq8.12-time-invariance-thesis-for-L-8.12.drv' failed with exit code 2;
       last 10 log lines:
       > Error: Cannot find a physical path bound to logical path matching suffix
       > Checker and prefix MetaCoq.
       >
       > make[3]: *** [Makefile.coq:716: L/Tactics/Extract.vo] Error 1
       > make[3]: *** Waiting for unfinished jobs....
       > make[2]: *** [Makefile.coq:339: all] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-coq8.12-time-invariance-thesis-for-L-8.12.drv-0/source/theories'
       > make[1]: *** [Makefile:3: all] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-coq8.12-time-invariance-thesis-for-L-8.12.drv-0/source/theories'
       > make: *** [Makefile:3: all] Error 2
       For full logs, run 'nix log /nix/store/wv2km4jr5z00wad8p2yr7kx5qz0yg6ll-coq8.12-time-invariance-thesis-for-L-8.12.drv'.
```
