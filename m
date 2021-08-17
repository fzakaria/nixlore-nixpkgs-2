From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gay: init at 1.2.8
Date: Tue, 17 Aug 2021 11:41:13 +0000
Message-ID: <134375.c900223489@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375#issuecomment-900223489
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134375` at 8bcad47e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gay

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/gay/default.nix:16:0:
```
   |
16 |     description = "Colour your text / terminal to be more gay.";
   | ^
```
--------

Result of `nixpkgs-review pr 134375` at 8de372da run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gay

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/gay/default.nix:16:0:
```
   |
16 |     description = "Colour your text / terminal to be more gay";
   | ^
```
