From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pymavlink: 2.4.14 -> 2.4.15
Date: Thu, 22 Apr 2021 04:42:54 +0000
Message-ID: <120139.c824533586@nixpkgs.nixlore.dev>
In-Reply-To: <120139@nixpkgs.nixlore.dev>
References: <120139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120139#issuecomment-824533586
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120139` at cf4d2930 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mavproxy

  2 packages built successfully:

- python38Packages.pymavlink
- python39Packages.pymavlink

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pymavlink/default.nix:20:5:
```
   |
20 |     license = licenses.lgpl3;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pymavlink/default.nix:18:0:
```
   |
18 |     description = "Python MAVLink interface and utilities";
   | ^
```
--------

Result of `nixpkgs-review pr 120139` at cf4d2930 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mavproxy

  2 packages built successfully:

- python38Packages.pymavlink
- python39Packages.pymavlink

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pymavlink/default.nix:20:5:
```
   |
20 |     license = licenses.lgpl3;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pymavlink/default.nix:18:0:
```
   |
18 |     description = "Python MAVLink interface and utilities";
   | ^
```
