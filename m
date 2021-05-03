From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-signal: fix escape in postInstall
Date: Mon, 03 May 2021 11:18:58 +0000
Message-ID: <121584.c831196061@nixpkgs.nixlore.dev>
In-Reply-To: <121584@nixpkgs.nixlore.dev>
References: <121584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121584#issuecomment-831196061
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121584` at 88a43165 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mautrix-signal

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

Result of `nixpkgs-review pr 121584` at 88a43165 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mautrix-signal

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-signal/default.nix:50:0:
```
   |
50 |     description = "A Matrix-Signal puppeting bridge";
   | ^
```
