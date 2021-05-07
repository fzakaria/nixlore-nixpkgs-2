From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfc3339-validator: fix on darwin
Date: Fri, 07 May 2021 22:16:20 +0000
Message-ID: <122108.c834818527@nixpkgs.nixlore.dev>
In-Reply-To: <122108@nixpkgs.nixlore.dev>
References: <122108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122108#issuecomment-834818527
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122108` at 34d0d876 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- apache-airflow <https://gist.github.com/7e439c29e2a1ac87873b925c345457fb>
- python38Packages.connexion <https://gist.github.com/625cb5e182d3c4077f4c16cc9e1e41cf>
- python38Packages.flask-appbuilder <https://gist.github.com/209568b366ecd93559d84e4a603ba2cf>
- python39Packages.connexion <https://gist.github.com/424f05864ff8305221557924a8a07469>
- python39Packages.flask-appbuilder <https://gist.github.com/de4671c8e7261b346e683cb486728951>

  10 packages built successfully:

- python38Packages.apispec
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.prance
- python38Packages.rfc3339-validator
- python39Packages.apispec
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.prance
- python39Packages.rfc3339-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122108` at 34d0d876 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- apache-airflow <https://gist.github.com/a7e7717f1e970e0d7b1731f2b7a6999e>
- python38Packages.connexion <https://gist.github.com/d9ecd349750a7e6e77a3de247e46f3cc>
- python38Packages.flask-appbuilder <https://gist.github.com/22dfe5fb02698ac1c44ad9f07f4013ac>
- python39Packages.connexion <https://gist.github.com/ceb3c3324015cc6d2e915beaa3cecde8>
- python39Packages.flask-appbuilder <https://gist.github.com/cc342c023fd646aa568983119d66c8ea>

  10 packages built successfully:

- python38Packages.apispec
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.prance
- python38Packages.rfc3339-validator
- python39Packages.apispec
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.prance
- python39Packages.rfc3339-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
