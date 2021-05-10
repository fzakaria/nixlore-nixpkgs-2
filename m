From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: fix build
Date: Mon, 10 May 2021 15:06:33 +0000
Message-ID: <122457.c836814101@nixpkgs.nixlore.dev>
In-Reply-To: <122457@nixpkgs.nixlore.dev>
References: <122457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122457#issuecomment-836814101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122457` at b6e530a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dyndnsc
- python38Packages.fastapi
- python38Packages.json-logging
- python39Packages.fastapi
- python39Packages.json-logging

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/fastapi/default.nix:32:5:
```
   |
32 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 122457` at b6e530a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- dyndnsc
- python38Packages.fastapi
- python38Packages.json-logging
- python39Packages.fastapi
- python39Packages.json-logging

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/fastapi/default.nix:32:5:
```
   |
32 |     (fetchpatch {
   |     ^
```
