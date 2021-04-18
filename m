From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pikepdf: add patch for CVE-2021-29421
Date: Sun, 18 Apr 2021 12:32:29 +0000
Message-ID: <119787.c821984629@nixpkgs.nixlore.dev>
In-Reply-To: <119787@nixpkgs.nixlore.dev>
References: <119787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119787#issuecomment-821984629
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119787` at 3e30d017 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ocrmypdf <https://gist.github.com/54a6fa1c2b9375805f6405e52f98c4e5>

  5 packages built successfully:

- img2pdf (python38Packages.img2pdf)
- pdfarranger
- python37Packages.img2pdf
- python37Packages.pikepdf
- python38Packages.pikepdf

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pikepdf/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `python3`.
Near pkgs/development/python-modules/pikepdf/default.nix:17:3:
```
   |
17 | , python3
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pikepdf/default.nix:35:5:
```
   |
35 |     ./1.18.0-CVE-2021-29421.patch
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119787` at 3e30d017 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- img2pdf (python38Packages.img2pdf)
- ocrmypdf
- pdfarranger
- python37Packages.img2pdf
- python37Packages.pikepdf
- python38Packages.pikepdf

  3 suggestions:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/development/python-modules/pikepdf/default.nix:17:3:
```
   |
17 | , python3
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pikepdf/default.nix:35:5:
```
   |
35 |     ./1.18.0-CVE-2021-29421.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pikepdf/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
