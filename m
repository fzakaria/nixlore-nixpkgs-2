From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-cloud-access-context-manager: 0.1.6 -> 0.1.7
Date: Tue, 24 Aug 2021 08:45:18 +0000
Message-ID: <135503.c904447959@nixpkgs.nixlore.dev>
In-Reply-To: <135503@nixpkgs.nixlore.dev>
References: <135503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135503#issuecomment-904447959
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135503` at 0039dff7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-asset
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-asset

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-access-context-manager/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder, google-api-core }:
  |                                       ^
```
--------

Result of `nixpkgs-review pr 135503` at 0039dff7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.google-cloud-access-context-manager
- python38Packages.google-cloud-asset
- python39Packages.google-cloud-access-context-manager
- python39Packages.google-cloud-asset

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'google-api-core[grpc] >= 1.26.0, < 2.0.0dev' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/google-cloud-access-context-manager/default.nix:27:0:
```
   |
27 |     description = "Protobufs for Google Access Context Manager.";
   | ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/google-cloud-access-context-manager/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder, google-api-core }:
  |                                       ^
```
