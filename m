From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 2.7.1 -> 2.11.0
Date: Tue, 09 Mar 2021 00:38:32 +0000
Message-ID: <115460.c793204578@nixpkgs.nixlore.dev>
In-Reply-To: <115460@nixpkgs.nixlore.dev>
References: <115460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115460#issuecomment-793204578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115460` at 8abd400f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- pre-commit <https://gist.github.com/15a87057a54b51148335fbcd549230e1> (python38Packages.pre-commit)
- python39Packages.pre-commit <https://gist.github.com/3f9e228dd33127e96c6b364d375b1c8b>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pre-commit/default.nix:29:5:
```
   |
29 |     ./hook-tmpl-use-the-hardcoded-path-to-pre-commit.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pre-commit/default.nix:30:5:
```
   |
30 |     ./languages-use-the-hardcoded-path-to-python-binaries.patch
   |     ^
```
- warning: unused-argument

Unused argument: `futures`.
Near pkgs/development/python-modules/pre-commit/default.nix:5:3:
```
  |
5 | , futures
  |   ^
```
