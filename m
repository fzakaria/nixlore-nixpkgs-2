From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry: 1.1.7 -> 1.1.8
Date: Tue, 24 Aug 2021 08:59:14 +0000
Message-ID: <135502.c904458165@nixpkgs.nixlore.dev>
In-Reply-To: <135502@nixpkgs.nixlore.dev>
References: <135502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135502#issuecomment-904458165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135502` at 915fd52a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  37 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- echidna
- impressive
- odpdown
- opentsdb
- pig
- processing
- python38Packages.cnvkit
- python38Packages.datashader
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.ignite
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.cnvkit
- python39Packages.datashader
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.ignite
- python39Packages.pytorchWithCuda
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.tensorflowWithCuda
- python39Packages.textacy
- python39Packages.thinc
- spark
- spring
- springLobby

  2 packages failed to build:

- python38Packages.pylint <https://gist.github.com/542a2bfc79a6bf61228e743b7ebd38a4>
- python38Packages.pylint-plugin-utils <https://gist.github.com/a05c72631e525e790f6553cef356ce15>

  1480 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_9 (python39Packages.ansible)
- ...

  24 packages built successfully:

- python38Packages.astroid
- python38Packages.isort
- python38Packages.maya
- python38Packages.pendulum
- python38Packages.poetry-core
- python38Packages.pytest-isort
- python38Packages.pytest-socket
- python38Packages.rich
- python38Packages.unpaddedbase64
- python38Packages.validators
- python39Packages.astroid
- python39Packages.cssselect2
- python39Packages.isort
- python39Packages.pendulum
- python39Packages.poetry-core
- python39Packages.pylint
- python39Packages.pylint-plugin-utils
- python39Packages.pytest-isort
- python39Packages.pytest-socket
- python39Packages.rich
- python39Packages.tbm-utils
- python39Packages.tinycss2
- python39Packages.unpaddedbase64
- python39Packages.validators

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pylint/default.nix:74:5:
```
   |
74 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `isort`.
Near pkgs/development/python-modules/poetry-core/default.nix:4:3:
```
  |
4 | , isort
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/astroid/default.nix:52:5:
```
   |
52 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135502` at f1366b68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- opentsdb
- pig
- spark
- unifi-video

  1597 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_9 (python39Packages.ansible)
- ...

  20 packages built successfully:

- python38Packages.astroid
- python38Packages.isort
- python38Packages.poetry-core
- python38Packages.pylint
- python38Packages.pytest-isort
- python38Packages.pytest-socket
- python38Packages.rich
- python38Packages.validators
- python39Packages.astroid
- python39Packages.cssselect2
- python39Packages.isort
- python39Packages.pendulum
- python39Packages.poetry-core
- python39Packages.pylint
- python39Packages.pytest-isort
- python39Packages.pytest-socket
- python39Packages.rich
- python39Packages.tinycss2
- python39Packages.unpaddedbase64
- python39Packages.validators

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pylint/default.nix:74:5:
```
   |
74 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/astroid/default.nix:52:5:
```
   |
52 |     maintainers = with maintainers; [ ];
   |     ^
```
