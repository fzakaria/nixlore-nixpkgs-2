From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] azure-cli: 2.26.1 -> 2.28.0
Date: Sun, 12 Sep 2021 06:06:39 +0000
Message-ID: <137461.c917564336@nixpkgs.nixlore.dev>
In-Reply-To: <137461@nixpkgs.nixlore.dev>
References: <137461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137461#issuecomment-917564336
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137461` at 0d33362f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-batchai
- python38Packages.azure-mgmt-iothubprovisioningservices
- python38Packages.azure-mgmt-sqlvirtualmachine
- python38Packages.azure-synapse-managedprivateendpoints
- python39Packages.azure-mgmt-batchai
- python39Packages.azure-mgmt-iothubprovisioningservices
- python39Packages.azure-mgmt-sqlvirtualmachine
- python39Packages.azure-synapse-managedprivateendpoints

  9 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:9:3:
```
  |
9 | , isPy3k
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=3.2,<3.4' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:265:0:
```
    |
265 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Batch AI Management Client Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-managedprivateendpoints/default.nix:28:0:
```
   |
28 |     description = "Microsoft Azure Synapse Managed Private Endpoints Client Library for Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'mock~=4.0' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:265:0:
```
    |
265 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure IoTHub Provisioning Services Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 137461` at 0d33362f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-batchai
- python38Packages.azure-mgmt-iothubprovisioningservices
- python38Packages.azure-mgmt-sqlvirtualmachine
- python38Packages.azure-synapse-managedprivateendpoints
- python39Packages.azure-mgmt-batchai
- python39Packages.azure-mgmt-iothubprovisioningservices
- python39Packages.azure-mgmt-sqlvirtualmachine
- python39Packages.azure-synapse-managedprivateendpoints

  9 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:9:3:
```
  |
9 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure IoTHub Provisioning Services Client Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-managedprivateendpoints/default.nix:28:0:
```
   |
28 |     description = "Microsoft Azure Synapse Managed Private Endpoints Client Library for Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=3.2,<3.4' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:265:0:
```
    |
265 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'mock~=4.0' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:265:0:
```
    |
265 |     description = "Next generation multi-platform command line experience for Azure";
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

Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Batch AI Management Client Library";
   | ^
```
