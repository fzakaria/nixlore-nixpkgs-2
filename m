From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sphinx-material: init at 0.0.32
Date: Wed, 21 Apr 2021 13:56:01 +0000
Message-ID: <120057.c824081633@nixpkgs.nixlore.dev>
In-Reply-To: <120057@nixpkgs.nixlore.dev>
References: <120057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120057#issuecomment-824081633
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120057` at 81508237 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.css-html-js-minify
- python38Packages.sphinx-material
- python39Packages.css-html-js-minify
- python39Packages.sphinx-material

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/css-html-js-minify/default.nix:19:5:
```
   |
19 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/css-html-js-minify/default.nix:19:5:
```
   |
19 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 120057` at 81508237 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.css-html-js-minify
- python38Packages.sphinx-material
- python39Packages.css-html-js-minify
- python39Packages.sphinx-material

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/css-html-js-minify/default.nix:19:5:
```
   |
19 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/css-html-js-minify/default.nix:19:5:
```
   |
19 |     license = with licenses; [ gpl3 lgpl3 ];
   |     ^
```
