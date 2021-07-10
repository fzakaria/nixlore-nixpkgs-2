From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.1.1 -> 2021-07-01
Date: Sat, 10 Jul 2021 09:23:27 +0000
Message-ID: <129824.c877604437@nixpkgs.nixlore.dev>
In-Reply-To: <129824@nixpkgs.nixlore.dev>
References: <129824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129824#issuecomment-877604437
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129824` at f395d9bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- mautrix-signal
- mautrix-telegram
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-signal/default.nix:50:0:
```
   |
50 |     description = "A Matrix-Signal puppeting bridge";
   | ^
```
--------

Result of `nixpkgs-review pr 129824` at f395d9bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- mautrix-signal
- mautrix-telegram
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-signal/default.nix:50:0:
```
   |
50 |     description = "A Matrix-Signal puppeting bridge";
   | ^
```
