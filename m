From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notmuch2: fix build
Date: Fri, 06 Aug 2021 01:40:01 +0000
Message-ID: <132829.c893939506@nixpkgs.nixlore.dev>
In-Reply-To: <132829@nixpkgs.nixlore.dev>
References: <132829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132829#issuecomment-893939506
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132829` at 3346e0af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.notmuch2
- python39Packages.notmuch2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/2.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 132829` at 3346e0af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.notmuch2
- python39Packages.notmuch2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/notmuch/2.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
