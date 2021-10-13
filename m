From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 12.6.0 -> 12.7.0
Date: Wed, 13 Oct 2021 19:15:32 +0000
Message-ID: <141553.c942637552@nixpkgs.nixlore.dev>
In-Reply-To: <141553@nixpkgs.nixlore.dev>
References: <141553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141553#issuecomment-942637552
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141553` at a955e43a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ocrmypdf (python39Packages.ocrmypdf)
- paperless-ng
- python38Packages.ocrmypdf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/ocrmypdf/default.nix:49:5:
```
   |
49 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 141553` at a955e43a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ocrmypdf (python39Packages.ocrmypdf)
- paperless-ng
- python38Packages.ocrmypdf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/ocrmypdf/default.nix:49:5:
```
   |
49 |     (substituteAll {
   |     ^
```
