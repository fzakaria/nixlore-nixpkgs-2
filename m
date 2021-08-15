From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 15 Aug 2021 14:26:38 +0000
Message-ID: <133984.c899058900@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-899058900
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133984` at 749d922f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools <https://gist.github.com/e652358722582fa9afcd961b95033124>

  12 packages built successfully:

- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pagessrht
- sourcehut.pastesrht
- sourcehut.todosrht

  11 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/builds.nix:61:0:
```
   |
61 |     description = "Continuous integration service for the sr.ht network";
   | ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/applications/version-management/sourcehut/core.nix:28:3:
```
   |
28 | , writeText
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/git.nix:77:0:
```
   |
77 |     description = "Git repository hosting service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/dispatch.nix:36:0:
```
   |
36 |     description = "Task dispatcher and service integration tool for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/man.nix:34:0:
```
   |
34 |     description = "Wiki service for the sr.ht network";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/sourcehut/pages.nix:34:5:
```
   |
34 |     license = licenses.agpl3;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/paste.nix:34:0:
```
   |
34 |     description = "Ad-hoc text file hosting service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/lists.nix:42:0:
```
   |
42 |     description = "Mailing list service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/meta.nix:71:0:
```
   |
71 |     description = "Account management service for the sr.ht network";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/version-management/sourcehut/core.nix:49:5:
```
   |
49 |     ./disable-npm-install.patch
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/hg.nix:37:0:
```
   |
37 |     description = "Mercurial repository hosting service for the sr.ht network";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133984` at 749d922f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools <https://gist.github.com/af7c7a420ad6f2fef0ea6e9948d06dce>

  12 packages built successfully:

- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pagessrht
- sourcehut.pastesrht
- sourcehut.todosrht

  11 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/dispatch.nix:36:0:
```
   |
36 |     description = "Task dispatcher and service integration tool for the sr.ht network";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/version-management/sourcehut/core.nix:49:5:
```
   |
49 |     ./disable-npm-install.patch
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/meta.nix:71:0:
```
   |
71 |     description = "Account management service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/builds.nix:61:0:
```
   |
61 |     description = "Continuous integration service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/hg.nix:37:0:
```
   |
37 |     description = "Mercurial repository hosting service for the sr.ht network";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/sourcehut/pages.nix:34:5:
```
   |
34 |     license = licenses.agpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/applications/version-management/sourcehut/core.nix:28:3:
```
   |
28 | , writeText
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/lists.nix:42:0:
```
   |
42 |     description = "Mailing list service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/man.nix:34:0:
```
   |
34 |     description = "Wiki service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/git.nix:77:0:
```
   |
77 |     description = "Git repository hosting service for the sr.ht network";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/version-management/sourcehut/paste.nix:34:0:
```
   |
34 |     description = "Ad-hoc text file hosting service for the sr.ht network";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
