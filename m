From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] ocrmypdf: 11.7.3 -> 12.3.0
Date: Thu, 05 Aug 2021 01:50:15 +0000
Message-ID: <132720.c893100323@nixpkgs.nixlore.dev>
In-Reply-To: <132720@nixpkgs.nixlore.dev>
References: <132720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132720#issuecomment-893100323
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132720` at 7959da7f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ocrmypdf

  2 suggestions:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/tools/text/ocrmypdf/default.nix:7:3:
```
  |
7 | , python3
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/text/ocrmypdf/default.nix:73:5:
```
   |
73 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 132720` at 7959da7f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ocrmypdf

  2 suggestions:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/tools/text/ocrmypdf/default.nix:7:3:
```
  |
7 | , python3
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/text/ocrmypdf/default.nix:73:5:
```
   |
73 |     (substituteAll {
   |     ^
```
