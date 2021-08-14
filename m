From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.limnoria: 2021.06.15 -> 2021.07.21
Date: Sat, 14 Aug 2021 08:05:34 +0000
Message-ID: <133870.c898862773@nixpkgs.nixlore.dev>
In-Reply-To: <133870@nixpkgs.nixlore.dev>
References: <133870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133870#issuecomment-898862773
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133870` at 5708e2a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 133870` at 5708e2a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
