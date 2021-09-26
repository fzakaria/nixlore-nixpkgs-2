From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.thrift: 0.13.0 -> 0.15.0
Date: Sun, 26 Sep 2021 06:47:25 +0000
Message-ID: <139503.c927245031@nixpkgs.nixlore.dev>
In-Reply-To: <139503@nixpkgs.nixlore.dev>
References: <139503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139503#issuecomment-927245031
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139503` at 964c8c0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.fastparquet
- python38Packages.intake-parquet
- python38Packages.thrift
- python39Packages.fastparquet
- python39Packages.intake-parquet
- python39Packages.thrift

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/thrift/default.nix:22:0:
```
   |
22 |     description = "Python bindings for the Apache Thrift RPC system";
   | ^
```
