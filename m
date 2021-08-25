From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins-job-builder: 3.9.0 -> 3.10.0
Date: Wed, 25 Aug 2021 03:50:11 +0000
Message-ID: <135522.c905159908@nixpkgs.nixlore.dev>
In-Reply-To: <135522@nixpkgs.nixlore.dev>
References: <135522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135522#issuecomment-905159908
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135522` at 1401511b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- jenkins-job-builder (python39Packages.jenkins-job-builder)
- python38Packages.jenkins-job-builder

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy27
  |                                       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jenkins-job-builder/default.nix:33:5:
```
   |
33 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 135522` at 1401511b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- jenkins-job-builder (python39Packages.jenkins-job-builder)
- python38Packages.jenkins-job-builder

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jenkins-job-builder/default.nix:33:5:
```
   |
33 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/jenkins-job-builder/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy27
  |                                       ^
```
