From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.osmpythontools: 0.2.9 -> 0.3.0
Date: Sat, 13 Feb 2021 20:03:11 +0000
Message-ID: <113032.c778670674@nixpkgs.nixlore.dev>
In-Reply-To: <113032@nixpkgs.nixlore.dev>
References: <113032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113032#issuecomment-778670674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113032` at a065dc54 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.osmpythontools <https://gist.github.com/3a20cabd7228d8fbe6bf347bd5b23fc8>
- python38Packages.osmpythontools <https://gist.github.com/dc03fa41f974ff1389a6a2b90cd0b4ad>
- python39Packages.osmpythontools <https://gist.github.com/fd6fd9556b676dfb4a2425c6dcbaed2c>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/osmpythontools/default.nix:25:15:
```
   |
25 |   patches = [ ./remove-test-only-dependencies.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/osmpythontools/default.nix:58:5:
```
   |
58 |     license = licenses.gpl3;
   |     ^
```
