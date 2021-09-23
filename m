From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-servicebus: 7.0.0 -> 7.1.0
Date: Thu, 23 Sep 2021 12:23:36 +0000
Message-ID: <139148.c925760443@nixpkgs.nixlore.dev>
In-Reply-To: <139148@nixpkgs.nixlore.dev>
References: <139148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139148#issuecomment-925760443
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139148` at ccf7589b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 139148` at ccf7589b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
