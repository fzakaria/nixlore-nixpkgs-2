From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.datasette: add patch for CVE-2021-32670
Date: Wed, 09 Jun 2021 06:00:03 +0000
Message-ID: <126280.c857403555@nixpkgs.nixlore.dev>
In-Reply-To: <126280@nixpkgs.nixlore.dev>
References: <126280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126280#issuecomment-857403555
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126280` at eabf99b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- datasette (python38Packages.datasette)
- python39Packages.datasette

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/datasette/default.nix:41:5:
```
   |
41 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 126280` at eabf99b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- datasette (python38Packages.datasette)
- python39Packages.datasette

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/datasette/default.nix:41:5:
```
   |
41 |     (fetchpatch {
   |     ^
```
