From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.fastapi: add patch for CVE-2021-32677
Date: Sat, 26 Jun 2021 22:23:28 +0000
Message-ID: <128214.c869068514@nixpkgs.nixlore.dev>
In-Reply-To: <128214@nixpkgs.nixlore.dev>
References: <128214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128214#issuecomment-869068514
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128214` at 87a7a11a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python37Packages.fastapi
- python38Packages.fastapi

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/fastapi/default.nix:31:5:
```
   |
31 |     ./0.55.1-CVE-2021-32677.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 128214` at 87a7a11a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python37Packages.fastapi
- python38Packages.fastapi

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/fastapi/default.nix:31:5:
```
   |
31 |     ./0.55.1-CVE-2021-32677.patch
   |     ^
```
