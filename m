From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli, docker-compose: add to python3Packages
Date: Tue, 04 May 2021 17:03:43 +0000
Message-ID: <121716.c832098193@nixpkgs.nixlore.dev>
In-Reply-To: <121716@nixpkgs.nixlore.dev>
References: <121716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121716#issuecomment-832098193
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121716` at bc4048a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- arion
- aws-sam-cli (python38Packages.aws-sam-cli)
- docker-compose (python38Packages.docker-compose)
- python39Packages.aws-sam-cli
- python39Packages.docker-compose

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aws-sam-cli/default.nix:66:0:
```
   |
66 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/docker-compose/default.nix:44:0:
```
   |
44 |     description = "Multi-container orchestration for Docker";
   | ^
```
--------

Result of `nixpkgs-review pr 121716` at bc4048a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- arion
- aws-sam-cli (python38Packages.aws-sam-cli)
- docker-compose (python38Packages.docker-compose)
- python39Packages.aws-sam-cli
- python39Packages.docker-compose

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aws-sam-cli/default.nix:66:0:
```
   |
66 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/docker-compose/default.nix:44:0:
```
   |
44 |     description = "Multi-container orchestration for Docker";
   | ^
```
