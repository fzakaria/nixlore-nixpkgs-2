From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysmf: fix build with python 3.9
Date: Thu, 20 May 2021 07:50:34 +0000
Message-ID: <123776.c844823932@nixpkgs.nixlore.dev>
In-Reply-To: <123776@nixpkgs.nixlore.dev>
References: <123776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123776#issuecomment-844823932
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123776` at 9ece3b36 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- mididings
- python38Packages.pysmf
- python39Packages.pysmf
- tests.trivial

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pysmf/default.nix:23:5:
```
   |
23 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 123776` at 9ece3b36 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mididings
- python38Packages.pysmf
- python39Packages.pysmf

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pysmf/default.nix:23:5:
```
   |
23 |     maintainers = [ ];
   |     ^
```
