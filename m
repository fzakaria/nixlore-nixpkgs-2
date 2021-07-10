From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-translator: 1.36.0 -> 1.37.0 | aws-sam-cli: 1.23.0 -> 1.26.0
Date: Sat, 10 Jul 2021 08:21:09 +0000
Message-ID: <129820.c877595056@nixpkgs.nixlore.dev>
In-Reply-To: <129820@nixpkgs.nixlore.dev>
References: <129820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129820#issuecomment-877595056
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129820` at de6a909e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  34 packages skipped due to time constraints:

- aws-sam-cli
- python38Packages.celery
- python38Packages.cfn-lint
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python38Packages.gensim
- python38Packages.moto
- python38Packages.pathy
- python38Packages.smart-open
- ...

  2 packages built successfully:

- python38Packages.aws-sam-translator
- python39Packages.aws-sam-translator

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aws-sam-translator/default.nix:31:0:
```
   |
31 |     description = "Python library to transform SAM templates into AWS CloudFormation templates";
   | ^
```
--------

Result of `nixpkgs-review pr 129820` at de6a909e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages skipped due to time constraints:

- aws-sam-cli
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.celery
- python38Packages.cfn-lint
- python38Packages.django-raster
- ...

  2 packages built successfully:

- python38Packages.aws-sam-translator
- python39Packages.aws-sam-translator

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aws-sam-translator/default.nix:31:0:
```
   |
31 |     description = "Python library to transform SAM templates into AWS CloudFormation templates";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
