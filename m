From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.limnoria: 2021.03.13 -> 2021.03.18
Date: Sat, 27 Mar 2021 05:32:44 +0000
Message-ID: <117754.c808660250@nixpkgs.nixlore.dev>
In-Reply-To: <117754@nixpkgs.nixlore.dev>
References: <117754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117754#issuecomment-808660250
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117754` at e9bf9188 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.limnoria
- python39Packages.limnoria

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/limnoria/default.nix:26:0:
```
   |
26 |     description = "A modified version of Supybot, an IRC bot";
   | ^
```
--------

Result of `nixpkgs-review pr 117754` at e9bf9188 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.limnoria
- python39Packages.limnoria

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/limnoria/default.nix:26:0:
```
   |
26 |     description = "A modified version of Supybot, an IRC bot";
   | ^
```
