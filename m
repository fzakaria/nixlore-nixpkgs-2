From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] backport python3Packages.furl: fix build
Date: Mon, 29 Mar 2021 18:44:44 +0000
Message-ID: <117950.c809621723@nixpkgs.nixlore.dev>
In-Reply-To: <117950@nixpkgs.nixlore.dev>
References: <117950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117950#issuecomment-809621723
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117950` at fb46901e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- etesync-dav
- python27Packages.furl
- python37Packages.etesync
- python37Packages.furl
- python38Packages.etesync
- python38Packages.furl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/furl/default.nix:21:5:
```
   |
21 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 117950` at fb46901e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- etesync-dav
- python27Packages.furl
- python37Packages.etesync
- python37Packages.furl
- python38Packages.etesync
- python38Packages.furl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/furl/default.nix:21:5:
```
   |
21 |     (fetchpatch {
   |     ^
```
