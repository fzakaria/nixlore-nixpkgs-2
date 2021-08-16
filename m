From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Mon, 16 Aug 2021 23:49:00 +0000
Message-ID: <134282.c899889717@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#issuecomment-899889717
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134282` at 4acd0489 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- openstackclient <https://gist.github.com/05a71294452c9ae00591aacaf2e704c3>
- python38Packages.openstacksdk
- python38Packages.osc-lib <https://gist.github.com/2f47b8967d52424f8179522ed89974a4>
- python39Packages.openstacksdk
- python39Packages.osc-lib <https://gist.github.com/ea24069d428c5565f682d13d5c480cd5>

  30 packages built successfully:

- python38Packages.cinderclient
- python38Packages.debtcollector
- python38Packages.hacking
- python38Packages.keystoneauth1
- python38Packages.keystoneclient
- python38Packages.novaclient
- python38Packages.os-service-types
- python38Packages.oslo-config
- python38Packages.oslo-context
- python38Packages.oslo-i18n
- python38Packages.oslo-log
- python38Packages.oslo-serialization
- python38Packages.oslo-utils
- python38Packages.oslotest
- python38Packages.stestr
- python39Packages.cinderclient
- python39Packages.debtcollector
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.keystoneclient
- python39Packages.novaclient
- python39Packages.os-service-types
- python39Packages.oslo-config
- python39Packages.oslo-context
- python39Packages.oslo-i18n
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.oslotest
- stestr (python39Packages.stestr)

  2 suggestions:

- warning: unused-argument

Unused argument: `testscenarios`.
Near pkgs/development/python-modules/oslo-context/default.nix:3:21:
```
  |
3 | , stestr, oslotest, testscenarios }:
  |                     ^
```
- warning: unused-argument

Unused argument: `testscenarios`.
Near pkgs/development/python-modules/oslo-log/default.nix:3:21:
```
  |
3 | , stestr, oslotest, testscenarios }:
  |                     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134282` at 3b6937ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- openstackclient <https://gist.github.com/e68d695879b4389b0ddd7a154167900c>
- python38Packages.openstacksdk
- python38Packages.osc-lib <https://gist.github.com/6555ac983bfe6f264f3efa70a10a605b>
- python39Packages.openstacksdk
- python39Packages.osc-lib <https://gist.github.com/1b7a505dfaf893a3fc6e7c81c9f1f42c>

  30 packages built successfully:

- python38Packages.cinderclient
- python38Packages.debtcollector
- python38Packages.hacking
- python38Packages.keystoneauth1
- python38Packages.keystoneclient
- python38Packages.novaclient
- python38Packages.os-service-types
- python38Packages.oslo-config
- python38Packages.oslo-context
- python38Packages.oslo-i18n
- python38Packages.oslo-log
- python38Packages.oslo-serialization
- python38Packages.oslo-utils
- python38Packages.oslotest
- python38Packages.stestr
- python39Packages.cinderclient
- python39Packages.debtcollector
- python39Packages.hacking
- python39Packages.keystoneauth1
- python39Packages.keystoneclient
- python39Packages.novaclient
- python39Packages.os-service-types
- python39Packages.oslo-config
- python39Packages.oslo-context
- python39Packages.oslo-i18n
- python39Packages.oslo-log
- python39Packages.oslo-serialization
- python39Packages.oslo-utils
- python39Packages.oslotest
- stestr (python39Packages.stestr)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
