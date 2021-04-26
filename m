From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openapi-spec-validator: add missing dependency on openapi-schema-validator
Date: Mon, 26 Apr 2021 22:42:15 +0000
Message-ID: <120793.c827188251@nixpkgs.nixlore.dev>
In-Reply-To: <120793@nixpkgs.nixlore.dev>
References: <120793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120793#issuecomment-827188251
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120793` at 2e8fcd22 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- apache-airflow <https://gist.github.com/d71207f4d2a54c7dd94b413a263c65c3>
- python38Packages.connexion <https://gist.github.com/ddf87f8d2f515e6953928f42bf74179a>
- python38Packages.flask-appbuilder <https://gist.github.com/782f1a7dad2f79e8f26a563f8cbf4311>
- python39Packages.connexion <https://gist.github.com/b522f30563e107029ad99ec8012ca9ba>
- python39Packages.flask-appbuilder <https://gist.github.com/ef77337037746d27980cb99ee2c6df76>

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
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120793` at 2e8fcd22 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- apache-airflow <https://gist.github.com/18c0544e3cd5dc956d739f81f2e4faf5>
- python38Packages.connexion <https://gist.github.com/19413ecbd7d1fd8028e23628efc199ff>
- python38Packages.flask-appbuilder <https://gist.github.com/7d7ebc674a830e721cdc81ca70c4716b>
- python39Packages.connexion <https://gist.github.com/151a571a28894f3dcadfddbd77a8202c>
- python39Packages.flask-appbuilder <https://gist.github.com/eef15360b8adcf8cf66b711700140727>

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
Please exercise your independent judgement.
