From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.gensim: 4.1.0 -> 4.1.1
Date: Thu, 16 Sep 2021 04:23:48 +0000
Message-ID: <138087.c920564578@nixpkgs.nixlore.dev>
In-Reply-To: <138087@nixpkgs.nixlore.dev>
References: <138087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138087#issuecomment-920564578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138087` at 2b928617 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gensim
- python39Packages.gensim

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gensim/default.nix:38:0:
```
   |
38 |     description = "Topic-modelling library";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 138087` at 2b928617 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gensim
- python39Packages.gensim

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/gensim/default.nix:38:0:
```
   |
38 |     description = "Topic-modelling library";
   | ^
```
