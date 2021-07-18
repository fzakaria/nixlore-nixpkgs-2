From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subprocess-tee: init at 0.3.2
Date: Sun, 18 Jul 2021 20:54:53 +0000
Message-ID: <130576.c882115364@nixpkgs.nixlore.dev>
In-Reply-To: <130576@nixpkgs.nixlore.dev>
References: <130576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130576#issuecomment-882115364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130576` at d3968ea3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.subprocess-tee
- python39Packages.subprocess-tee

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/subprocess-tee/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130576` at d3968ea3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.subprocess-tee
- python39Packages.subprocess-tee

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/subprocess-tee/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
