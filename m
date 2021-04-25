From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.robotframework: 4.0 -> 4.0.1
Date: Sun, 25 Apr 2021 14:43:45 +0000
Message-ID: <120605.c826335976@nixpkgs.nixlore.dev>
In-Reply-To: <120605@nixpkgs.nixlore.dev>
References: <120605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120605#issuecomment-826335976
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120605` at 9db80bb1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.robotframework-selenium2library <https://gist.github.com/0d5198cfa59c9f0e64ca73cd5828e9b7>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/9e6cf4c16b6dd6325031f42e7256a8fa>
- python38Packages.robotframework-tools <https://gist.github.com/ffd02817f521625397c24cd270e03d64>
- python39Packages.robotframework-selenium2library <https://gist.github.com/03ad1192d6602c537337b6c857ee494f>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/c24327a1239e023a9219510f56f96b30>
- python39Packages.robotframework-tools <https://gist.github.com/7a86bd87aa710258beae5a844b3db78e>

  14 packages built successfully:

- python38Packages.robomachine
- python38Packages.robotframework
- python38Packages.robotframework-databaselibrary
- python38Packages.robotframework-requests
- python38Packages.robotframework-sshlibrary
- python38Packages.robotstatuschecker
- python38Packages.robotsuite
- python39Packages.robomachine
- python39Packages.robotframework
- python39Packages.robotframework-databaselibrary
- python39Packages.robotframework-requests
- python39Packages.robotframework-sshlibrary
- python39Packages.robotstatuschecker
- python39Packages.robotsuite

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/robotframework/default.nix:14:0:
```
   |
14 |     description = "Generic test automation framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120605` at 9db80bb1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.robotframework-selenium2library <https://gist.github.com/8c5ddb876bcea3a6dc5d08464ebfba4d>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/ec96497eb81ad4bfaeb608b84e1946f3>
- python38Packages.robotframework-tools <https://gist.github.com/b60d9d0c98c6054f36698e33413306e9>
- python39Packages.robotframework-selenium2library <https://gist.github.com/eb22890c87341b0e8bda5dd204ec4204>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/9a1732aff751d4eca03f0192f6c255f8>
- python39Packages.robotframework-tools <https://gist.github.com/fd150dcf0eabb2d8d033e8a357c434af>

  14 packages built successfully:

- python38Packages.robomachine
- python38Packages.robotframework
- python38Packages.robotframework-databaselibrary
- python38Packages.robotframework-requests
- python38Packages.robotframework-sshlibrary
- python38Packages.robotstatuschecker
- python38Packages.robotsuite
- python39Packages.robomachine
- python39Packages.robotframework
- python39Packages.robotframework-databaselibrary
- python39Packages.robotframework-requests
- python39Packages.robotframework-sshlibrary
- python39Packages.robotstatuschecker
- python39Packages.robotsuite

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/robotframework/default.nix:14:0:
```
   |
14 |     description = "Generic test automation framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
