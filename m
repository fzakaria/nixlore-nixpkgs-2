From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wavedrom: init at 2.0.3.post2
Date: Sat, 11 Sep 2021 01:24:33 +0000
Message-ID: <137313.c917313135@nixpkgs.nixlore.dev>
In-Reply-To: <137313@nixpkgs.nixlore.dev>
References: <137313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137313#issuecomment-917313135
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137313` at fb25bbdd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.wavedrom
- python39Packages.wavedrom

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/wavedrom/default.nix:53:16:
```
   |
53 |     homepage = https://github.com/wallento/wavedrompy;
   |                ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/wavedrom/default.nix:45:3:
```
   |
45 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137313` at fb25bbdd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.wavedrom
- python39Packages.wavedrom

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/wavedrom/default.nix:45:3:
```
   |
45 |   checkPhase = ''
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/wavedrom/default.nix:53:16:
```
   |
53 |     homepage = https://github.com/wallento/wavedrompy;
   |                ^
```
