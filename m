From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jenkins-job-builder: 3.8.0 -> 3.9.0
Date: Fri, 19 Mar 2021 04:12:58 +0000
Message-ID: <116817.c802539067@nixpkgs.nixlore.dev>
In-Reply-To: <116817@nixpkgs.nixlore.dev>
References: <116817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116817#issuecomment-802539067
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116817` at cd1fd590 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- jenkins-job-builder <https://gist.github.com/2a7b8b28e356b79687fe5a7dd532df50> (python38Packages.jenkins-job-builder)
- python39Packages.jenkins-job-builder <https://gist.github.com/a1ba37913bab62637b0f4fc367361473>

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
