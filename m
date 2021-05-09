From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexcel-xls: unbreak
Date: Sun, 09 May 2021 08:04:22 +0000
Message-ID: <122311.c835736345@nixpkgs.nixlore.dev>
In-Reply-To: <122311@nixpkgs.nixlore.dev>
References: <122311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122311#issuecomment-835736345
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122311` at f1da2e02 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pyexcel-ods
- python38Packages.pyexcel-xls
- python39Packages.pyexcel-ods
- python39Packages.pyexcel-xls

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pyexcel-xls/default.nix:21:15:
```
   |
21 |   patches = [ ./remove-xlsx-test.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 122311` at f1da2e02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pyexcel-ods
- python38Packages.pyexcel-xls
- python39Packages.pyexcel-ods
- python39Packages.pyexcel-xls

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pyexcel-xls/default.nix:21:15:
```
   |
21 |   patches = [ ./remove-xlsx-test.patch ];
   |               ^
```
