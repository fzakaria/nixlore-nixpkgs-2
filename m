From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-cli: init at 2.23.0
Date: Wed, 14 Apr 2021 12:12:33 +0000
Message-ID: <119412.c819470456@nixpkgs.nixlore.dev>
In-Reply-To: <119412@nixpkgs.nixlore.dev>
References: <119412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119412#issuecomment-819470456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119412` at bb9a91bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- oci-cli
- python38Packages.oci
- python39Packages.oci

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/oci/default.nix:45:0:
```
   |
45 |     description = "Oracle Cloud Infrastructure Python SDK";
   | ^
```
--------

Result of `nixpkgs-review pr 119412` at bb9a91bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- oci-cli
- python38Packages.oci
- python39Packages.oci

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/oci/default.nix:45:0:
```
   |
45 |     description = "Oracle Cloud Infrastructure Python SDK";
   | ^
```
