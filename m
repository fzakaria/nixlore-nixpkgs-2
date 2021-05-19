From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlc: init at 1.11
Date: Wed, 19 May 2021 03:07:37 +0000
Message-ID: <123613.c843708837@nixpkgs.nixlore.dev>
In-Reply-To: <123613@nixpkgs.nixlore.dev>
References: <123613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123613#issuecomment-843708837
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123613` at 3be7208d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- wlc (python38Packages.wlc)
- python39Packages.wlc
- tests.trivial

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/wlc/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/tools/misc/wlc/default.nix:2:3:
```
  |
2 | , pkgs
  |   ^
```
--------

Result of `nixpkgs-review pr 123613` at 3be7208d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- wlc (python38Packages.wlc)
- python39Packages.wlc

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/wlc/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/tools/misc/wlc/default.nix:2:3:
```
  |
2 | , pkgs
  |   ^
```
