From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.azure-mgmt-containerinstance: 8.0.0 -> 9.0.0
Date: Wed, 22 Sep 2021 19:29:02 +0000
Message-ID: <138990.c925254853@nixpkgs.nixlore.dev>
In-Reply-To: <138990@nixpkgs.nixlore.dev>
References: <138990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138990#issuecomment-925254853
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138990` at 42a36eee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-containerinstance
- python39Packages.azure-mgmt-containerinstance

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Container Instance Client Library";
   | ^
```
--------

Result of `nixpkgs-review pr 138990` at eb1db6ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- azure-cli
- python38Packages.azure-mgmt-containerinstance
- python39Packages.azure-mgmt-containerinstance
