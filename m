From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins-job-builder: 3.8.0 -> 3.9.0
Date: Thu, 18 Mar 2021 12:43:22 +0000
Message-ID: <116723.c801894498@nixpkgs.nixlore.dev>
In-Reply-To: <116723@nixpkgs.nixlore.dev>
References: <116723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116723#issuecomment-801894498
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116723` at 3df59a7a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- jenkins-job-builder <https://gist.github.com/1e8f6988237c62ea68646328e5be03e7> (python38Packages.jenkins-job-builder)
- python39Packages.jenkins-job-builder <https://gist.github.com/3d4e49ce2f4a65fc9c5658720b07625c>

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
