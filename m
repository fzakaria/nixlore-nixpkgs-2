From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Mon, 15 Mar 2021 01:21:46 +0000
Message-ID: <116367.c799027749@nixpkgs.nixlore.dev>
In-Reply-To: <116367@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#issuecomment-799027749
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116367` at d1a4de37 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gensim <https://gist.github.com/64ca91d8b320fc58c89067046a425acd>
- python38Packages.smart-open <https://gist.github.com/1128db63a5449df43b2a91e23f91ded0>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 116367` at d1a4de37 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.gensim <https://gist.github.com/d012463c2d4d1f94f942cc37626b3407>
- python38Packages.smart-open <https://gist.github.com/44cd5f28a316486c685869496e33c9d3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
