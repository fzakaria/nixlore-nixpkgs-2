From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 19:13:02 +0000
Message-ID: <119628.c821507238@nixpkgs.nixlore.dev>
In-Reply-To: <119628@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#issuecomment-821507238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119628` at 37a474c5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pysmartapp <https://gist.github.com/3ead7bf6f37e1a2517f1c849165e985b>
- python38Packages.pysmartthings <https://gist.github.com/5d7b3b2ec2f77c907f2a9cdead61e6f5>
- python39Packages.pysmartapp <https://gist.github.com/eafbb1be5d06fecb9b19320c131bcadf>
- python39Packages.pysmartthings <https://gist.github.com/aa51c56b3f6367831b5da30f11b33ad2>

  4 packages built successfully:

- python38Packages.homeconnect
- python38Packages.smhi
- python39Packages.homeconnect
- python39Packages.smhi

  3 suggestions:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/pysmartapp/default.nix:4:3:
```
  |
4 | , six
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/homeconnect/default.nix:25:0:
```
   |
25 |     description = "Simple Python client for the BSH Home Connect REST API implementing OAuth 2 authentication, REST calls, and SSE event stream parsing";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/smhi/default.nix:49:0:
```
   |
49 |     description = "Python library for accessing SMHI open forecast data";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119628` at 37a474c5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pysmartapp <https://gist.github.com/0ebde0b54a013226255ba619d119b391>
- python38Packages.pysmartthings <https://gist.github.com/1abd5cf73a8d253ebe2bce185c3f5607>
- python39Packages.pysmartapp <https://gist.github.com/6f44b75e4f40f32c3bb4abeda9838558>
- python39Packages.pysmartthings <https://gist.github.com/47238752844b50d0363afc1c658c092b>

  4 packages built successfully:

- python38Packages.homeconnect
- python38Packages.smhi
- python39Packages.homeconnect
- python39Packages.smhi

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/smhi/default.nix:49:0:
```
   |
49 |     description = "Python library for accessing SMHI open forecast data";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/homeconnect/default.nix:25:0:
```
   |
25 |     description = "Simple Python client for the BSH Home Connect REST API implementing OAuth 2 authentication, REST calls, and SSE event stream parsing";
   | ^
```
- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/pysmartapp/default.nix:4:3:
```
  |
4 | , six
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
