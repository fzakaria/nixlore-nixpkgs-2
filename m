From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoof-mac: init at unstable-2018-01-27
Date: Wed, 08 Sep 2021 07:09:49 +0000
Message-ID: <137071.c914979408@nixpkgs.nixlore.dev>
In-Reply-To: <137071@nixpkgs.nixlore.dev>
References: <137071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137071#issuecomment-914979408
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137071` at 21cb9e80 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spoof-mac

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/networking/spoof-mac/default.nix:20:0:
```
   |
20 |     description = "Change your MAC address for debugging purposes";
   | ^
```
--------

Result of `nixpkgs-review pr 137071` at 21cb9e80 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- spoof-mac

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/networking/spoof-mac/default.nix:20:0:
```
   |
20 |     description = "Change your MAC address for debugging purposes";
   | ^
```
