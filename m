From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.elasticsearch: Revert updates >7.13.1
Date: Thu, 09 Sep 2021 11:10:55 +0000
Message-ID: <137174.c915990549@nixpkgs.nixlore.dev>
In-Reply-To: <137174@nixpkgs.nixlore.dev>
References: <137174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137174#issuecomment-915990549
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137174` at e12c6677 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- archivy
- elasticsearch-curator
- mailman-web (python39Packages.mailman-web)
- python38Packages.elasticsearch
- python38Packages.elasticsearchdsl (python38Packages.elasticsearch-dsl)
- python38Packages.flask_elastic
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.elasticsearch
- python39Packages.elasticsearchdsl (python39Packages.elasticsearch-dsl)
- python39Packages.flask_elastic
- python39Packages.hyperkitty

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/elasticsearch/default.nix:24:0:
```
   |
24 |     description = "Official low-level client for Elasticsearch";
   | ^
```
--------

Result of `nixpkgs-review pr 137174` at e12c6677 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- archivy
- elasticsearch-curator
- mailman-web (python39Packages.mailman-web)
- python38Packages.elasticsearch
- python38Packages.elasticsearchdsl (python38Packages.elasticsearch-dsl)
- python38Packages.flask_elastic
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.elasticsearch
- python39Packages.elasticsearchdsl (python39Packages.elasticsearch-dsl)
- python39Packages.flask_elastic
- python39Packages.hyperkitty

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/elasticsearch/default.nix:24:0:
```
   |
24 |     description = "Official low-level client for Elasticsearch";
   | ^
```
