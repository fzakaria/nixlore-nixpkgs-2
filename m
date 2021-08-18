From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.elasticsearch-dsl: 7.3.0 -> 7.4.0
Date: Wed, 18 Aug 2021 20:46:40 +0000
Message-ID: <134622.c901419268@nixpkgs.nixlore.dev>
In-Reply-To: <134622@nixpkgs.nixlore.dev>
References: <134622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134622#issuecomment-901419268
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134622` at c149e8f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.elasticsearchdsl (python38Packages.elasticsearch-dsl)
- python39Packages.elasticsearchdsl (python39Packages.elasticsearch-dsl)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/elasticsearch-dsl/default.nix:28:0:
```
   |
28 |     description = "High level Python client for Elasticsearch";
   | ^
```
--------

Result of `nixpkgs-review pr 134622` at c149e8f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.elasticsearchdsl (python38Packages.elasticsearch-dsl)
- python39Packages.elasticsearchdsl (python39Packages.elasticsearch-dsl)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/elasticsearch-dsl/default.nix:28:0:
```
   |
28 |     description = "High level Python client for Elasticsearch";
   | ^
```
