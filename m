From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stevedore: 3.2.2 -> 3.3.0
Date: Thu, 22 Apr 2021 22:24:17 +0000
Message-ID: <120274.c825221951@nixpkgs.nixlore.dev>
In-Reply-To: <120274@nixpkgs.nixlore.dev>
References: <120274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120274#issuecomment-825221951
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120274` at 19e052d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  22 packages built successfully:

- checkov
- jenkins-job-builder (python38Packages.jenkins-job-builder)
- nox
- papis (python38Packages.papis)
- python38Packages.bandit
- python38Packages.bugwarrior
- python38Packages.cliff
- python38Packages.doc8
- python38Packages.dogpile_cache
- python38Packages.stevedore
- python38Packages.subliminal
- python38Packages.virtualenvwrapper
- python39Packages.bandit
- python39Packages.bugwarrior
- python39Packages.cliff
- python39Packages.doc8
- python39Packages.dogpile_cache
- python39Packages.jenkins-job-builder
- python39Packages.papis
- python39Packages.stevedore
- python39Packages.subliminal
- python39Packages.virtualenvwrapper

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/stevedore/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 120274` at 19e052d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  22 packages built successfully:

- checkov
- jenkins-job-builder (python38Packages.jenkins-job-builder)
- nox
- papis (python38Packages.papis)
- python38Packages.bandit
- python38Packages.bugwarrior
- python38Packages.cliff
- python38Packages.doc8
- python38Packages.dogpile_cache
- python38Packages.stevedore
- python38Packages.subliminal
- python38Packages.virtualenvwrapper
- python39Packages.bandit
- python39Packages.bugwarrior
- python39Packages.cliff
- python39Packages.doc8
- python39Packages.dogpile_cache
- python39Packages.jenkins-job-builder
- python39Packages.papis
- python39Packages.stevedore
- python39Packages.subliminal
- python39Packages.virtualenvwrapper

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/stevedore/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
