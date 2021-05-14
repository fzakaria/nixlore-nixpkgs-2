From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfc3339-validator: 0.1.3 -> 0.1.4
Date: Fri, 14 May 2021 16:25:58 +0000
Message-ID: <123000.c841350580@nixpkgs.nixlore.dev>
In-Reply-To: <123000@nixpkgs.nixlore.dev>
References: <123000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123000#issuecomment-841350580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123000` at 1f9a89ff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- apache-airflow <https://gist.github.com/f83ea8da2f078eef2b0390bd83fd5903>
- python38Packages.flask-appbuilder <https://gist.github.com/8f6408b534752e977621b1c52907ef03>
- python39Packages.flask-appbuilder <https://gist.github.com/3f4f2ff6f4f6dbfc690bdd445ec7a1e3>

  12 packages built successfully:

- python38Packages.apispec
- python38Packages.connexion
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.prance
- python38Packages.rfc3339-validator
- python39Packages.apispec
- python39Packages.connexion
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.prance
- python39Packages.rfc3339-validator

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/rfc3339-validator/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123000` at 1f9a89ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- apache-airflow <https://gist.github.com/3feae4a4fc532fcae4ab684f2597167a>
- python38Packages.flask-appbuilder <https://gist.github.com/dd46a15119949b6a449991f86f007bef>
- python39Packages.flask-appbuilder <https://gist.github.com/a0c85d571214e46b1256e55e9ba124a9>

  12 packages built successfully:

- python38Packages.apispec
- python38Packages.connexion
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.prance
- python38Packages.rfc3339-validator
- python39Packages.apispec
- python39Packages.connexion
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.prance
- python39Packages.rfc3339-validator

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/rfc3339-validator/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
