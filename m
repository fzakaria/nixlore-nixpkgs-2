From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 13:30:04 +0000
Message-ID: <118725.c814915673@nixpkgs.nixlore.dev>
In-Reply-To: <118725@nixpkgs.nixlore.dev>
References: <118725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725#issuecomment-814915673
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118725` at f62afcde run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- gen-oath-safe
- python38Packages.fido2
- python38Packages.solo-python
- python39Packages.aws-adfs
- python39Packages.fido2
- python39Packages.solo-python
- yubikey-manager
- yubikey-manager-qt

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yubikey-manager/default.nix:50:0:
```
   |
50 |     description = "Command line tool for configuring any YubiKey over all USB transports";
   | ^
```
--------

Result of `nixpkgs-review pr 118725` at f62afcde run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- gen-oath-safe
- python38Packages.fido2
- python38Packages.solo-python
- python39Packages.aws-adfs
- python39Packages.fido2
- python39Packages.solo-python
- yubikey-manager
- yubikey-manager-qt
- yubioath-desktop

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yubikey-manager/default.nix:50:0:
```
   |
50 |     description = "Command line tool for configuring any YubiKey over all USB transports";
   | ^
```
