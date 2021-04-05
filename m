From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Mon, 05 Apr 2021 16:39:39 +0000
Message-ID: <118610.c813493125@nixpkgs.nixlore.dev>
In-Reply-To: <118610@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#issuecomment-813493125
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118610` at 5f4f33ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- macs2

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/science/biology/macs2/default.nix:11:0:
```
   |
11 |       description = "Model-based Analysis for ChIP-Seq";
   | ^
```
--------

Result of `nixpkgs-review pr 118610` at 5f4f33ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- macs2

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/science/biology/macs2/default.nix:11:0:
```
   |
11 |       description = "Model-based Analysis for ChIP-Seq";
   | ^
```
