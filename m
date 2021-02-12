From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lice: 0.4 -> 0.6
Date: Fri, 12 Feb 2021 12:33:10 +0000
Message-ID: <112895.c778169235@nixpkgs.nixlore.dev>
In-Reply-To: <112895@nixpkgs.nixlore.dev>
References: <112895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112895#issuecomment-778169235
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112895` at 9bc90032 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lice <https://gist.github.com/f98ff2cb69fbb18d53ef6f8a922ac398>

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/tools/misc/lice/default.nix:25:16:
```
   |
25 |     homepage = https://github.com/licenses/lice;
   |                ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/tools/misc/lice/default.nix:21:3:
```
   |
21 |   checkPhase = "pytest";
   |   ^
```
