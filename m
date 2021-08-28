From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Sat, 28 Aug 2021 00:10:30 +0000
Message-ID: <135948.c907534081@nixpkgs.nixlore.dev>
In-Reply-To: <135948@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#issuecomment-907534081
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135948` at 0c2a4daa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- protonup (python39Packages.protonup)
- python38Packages.protonup

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/package-management/protonup/default.nix:23:0:
```
   |
23 |     description = "CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
   | ^
```
--------

Result of `nixpkgs-review pr 135948` at 0c2a4daa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- protonup (python39Packages.protonup)

  1 package built successfully:

- python38Packages.protonup

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/package-management/protonup/default.nix:23:0:
```
   |
23 |     description = "CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
   | ^
```
