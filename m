From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cliff: fix missing dependency, tests and adopt to openstack team
Date: Sun, 12 Sep 2021 20:57:45 +0000
Message-ID: <137557.c917709057@nixpkgs.nixlore.dev>
In-Reply-To: <137557@nixpkgs.nixlore.dev>
References: <137557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137557#issuecomment-917709057
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137557` at 6bb1eb1c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- openstackclient <https://gist.github.com/749a7a7caa8058cd277ffbafef4870c6> (python39Packages.python-openstackclient)
- python38Packages.openstacksdk
- python38Packages.osc-lib <https://gist.github.com/148ffa8c3708ba9daac108968b364cf9>
- python38Packages.python-openstackclient <https://gist.github.com/98420ca33971581e27fe2b9881fff4dd>
- python39Packages.openstacksdk
- python39Packages.osc-lib <https://gist.github.com/b20a1baedd174dbf88fa48cb92a5be04>

  2 packages skipped due to time constraints:

- python38Packages.optuna
- python39Packages.optuna

  34 packages built successfully:

- python38Packages.autopage
- python38Packages.cliff
- python38Packages.hacking
- python38Packages.keystoneauth1
- python38Packages.oslo-concurrency
- python38Packages.oslo-config
- python38Packages.oslo-context
- python38Packages.oslo-db
- python38Packages.oslo-i18n
- python38Packages.oslo-log
- python38Packages.oslo-serialization
- python38Packages.oslo-utils
- python38Packages.python-cinderclient
- python38Packages.python-keystoneclient
- python38Packages.python-novaclient
- python38Packages.stestr
- python38Packages.subunit2sql
- python39Packages.autopage
- python39Packages.cliff
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.oslo-concurrency
- python39Packages.oslo-config
- python39Packages.oslo-context
- python39Packages.oslo-db
- python39Packages.oslo-i18n
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.python-cinderclient
- python39Packages.python-keystoneclient
- python39Packages.python-novaclient
- python39Packages.stestr
- python39Packages.subunit2sql

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cliff/default.nix:47:0:
```
   |
47 |     description = "Command Line Interface Formulation Framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137557` at 6bb1eb1c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- openstackclient <https://gist.github.com/9a99c4955dd26684a40f1224fb7e50e3> (python39Packages.python-openstackclient)
- python38Packages.openstacksdk
- python38Packages.osc-lib <https://gist.github.com/223baa42eb73d04738078d4ab91aad28>
- python38Packages.python-openstackclient <https://gist.github.com/842298cb612ed4de6388cbc0bd660c04>
- python39Packages.openstacksdk
- python39Packages.osc-lib <https://gist.github.com/ecde30d985e3825bbf3213c89f315487>

  2 packages skipped due to time constraints:

- python38Packages.optuna
- python39Packages.optuna

  34 packages built successfully:

- python38Packages.autopage
- python38Packages.cliff
- python38Packages.hacking
- python38Packages.keystoneauth1
- python38Packages.oslo-concurrency
- python38Packages.oslo-config
- python38Packages.oslo-context
- python38Packages.oslo-db
- python38Packages.oslo-i18n
- python38Packages.oslo-log
- python38Packages.oslo-serialization
- python38Packages.oslo-utils
- python38Packages.python-cinderclient
- python38Packages.python-keystoneclient
- python38Packages.python-novaclient
- python38Packages.stestr
- python38Packages.subunit2sql
- python39Packages.autopage
- python39Packages.cliff
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.oslo-concurrency
- python39Packages.oslo-config
- python39Packages.oslo-context
- python39Packages.oslo-db
- python39Packages.oslo-i18n
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.python-cinderclient
- python39Packages.python-keystoneclient
- python39Packages.python-novaclient
- python39Packages.stestr
- python39Packages.subunit2sql

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cliff/default.nix:47:0:
```
   |
47 |     description = "Command Line Interface Formulation Framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
