From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pre-commit: 2.13.0 -> 2.14.0
Date: Tue, 17 Aug 2021 05:06:46 +0000
Message-ID: <134367.c899996707@nixpkgs.nixlore.dev>
In-Reply-To: <134367@nixpkgs.nixlore.dev>
References: <134367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134367#issuecomment-899996707
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134367` at 9c3de9dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- pre-commit (python39Packages.pre-commit)
- python38Packages.pre-commit
- wlc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pre-commit/default.nix:31:5:
```
   |
31 |     ./languages-use-the-hardcoded-path-to-python-binaries.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pre-commit/default.nix:30:5:
```
   |
30 |     ./hook-tmpl-use-the-hardcoded-path-to-pre-commit.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 134367` at 9c3de9dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- pre-commit (python39Packages.pre-commit)
- python38Packages.pre-commit
- wlc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pre-commit/default.nix:31:5:
```
   |
31 |     ./languages-use-the-hardcoded-path-to-python-binaries.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pre-commit/default.nix:30:5:
```
   |
30 |     ./hook-tmpl-use-the-hardcoded-path-to-pre-commit.patch
   |     ^
```
