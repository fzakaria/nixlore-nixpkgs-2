From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-servicebus: 6.0.0 -> 7.0.0
Date: Wed, 25 Aug 2021 04:57:39 +0000
Message-ID: <135618.c905183046@nixpkgs.nixlore.dev>
In-Reply-To: <135618@nixpkgs.nixlore.dev>
References: <135618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135618#issuecomment-905183046
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135618` at a23412bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-servicebus
- python39Packages.azure-mgmt-servicebus

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicebus/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Service Bus Management Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 135618` at a23412bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-servicebus
- python39Packages.azure-mgmt-servicebus

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicebus/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Service Bus Management Client Library";
   | ^
```
