From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fints: 3.0.0 -> 3.0.1
Date: Mon, 15 Mar 2021 08:35:35 +0000
Message-ID: <116386.c799226157@nixpkgs.nixlore.dev>
In-Reply-To: <116386@nixpkgs.nixlore.dev>
References: <116386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116386#issuecomment-799226157
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116386` at 8134b55d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.fints <https://gist.github.com/b06aa81327cda8b2e207535b8f34cdb2>
- python39Packages.fints <https://gist.github.com/a5602de4a5472612f210b8c1bb34e172>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/fints/default.nix:29:5:
```
   |
29 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 116386` at 8134b55d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.fints <https://gist.github.com/7a42641b9baeff41ab605882eb50fda7>
- python39Packages.fints <https://gist.github.com/610d873eab8594c7bd33a93c11cce3dc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/fints/default.nix:29:5:
```
   |
29 |     license = licenses.lgpl3;
   |     ^
```
