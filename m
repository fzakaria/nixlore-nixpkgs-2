From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypandoc: 1.5.0 -> 1.6.3
Date: Thu, 08 Jul 2021 19:05:03 +0000
Message-ID: <129653.c876675291@nixpkgs.nixlore.dev>
In-Reply-To: <129653@nixpkgs.nixlore.dev>
References: <129653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129653#issuecomment-876675291
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129653` at a4cff200 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./skip-tests.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 129653` at a4cff200 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apostrophe
- python38Packages.pypandoc
- python39Packages.pypandoc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:22:5:
```
   |
22 |     ./skip-tests.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pypandoc/default.nix:17:5:
```
   |
17 |     (substituteAll {
   |     ^
```
