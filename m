From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-iothubprovisioningservices: 0.2.0 -> 0.3.0
Date: Wed, 18 Aug 2021 14:57:48 +0000
Message-ID: <134600.c901186265@nixpkgs.nixlore.dev>
In-Reply-To: <134600@nixpkgs.nixlore.dev>
References: <134600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134600#issuecomment-901186265
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134600` at f8eead5c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- azure-cli <https://gist.github.com/0a7f2142802e138d2c84f8fffb72b9c5>

  2 packages built successfully:

- python38Packages.azure-mgmt-iothubprovisioningservices
- python39Packages.azure-mgmt-iothubprovisioningservices

  3 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure IoTHub Provisioning Services Client Library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134600` at f8eead5c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- azure-cli <https://gist.github.com/19cd2410072f808ac3ea0502a905f1f3>

  2 packages built successfully:

- python38Packages.azure-mgmt-iothubprovisioningservices
- python39Packages.azure-mgmt-iothubprovisioningservices

  3 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure IoTHub Provisioning Services Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
