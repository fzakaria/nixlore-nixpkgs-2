From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] g2o: fix CHOLMOD and upgrade
Date: Thu, 18 Feb 2021 02:33:24 +0000
Message-ID: <113539.c780999905@nixpkgs.nixlore.dev>
In-Reply-To: <113539@nixpkgs.nixlore.dev>
References: <113539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113539#issuecomment-780999905
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113539` at 0d518832 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- g2o <https://gist.github.com/68db65c3651bd6de5eaac586cd6ef570>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/g2o/default.nix:41:5:
```
   |
41 |     license = with licenses; [ bsd3 lgpl3 gpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/g2o/default.nix:41:5:
```
   |
41 |     license = with licenses; [ bsd3 lgpl3 gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 113539` at 0d518832 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- g2o <https://gist.github.com/38e1cda37859c5f0fbb10e79a57566ce>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/g2o/default.nix:41:5:
```
   |
41 |     license = with licenses; [ bsd3 lgpl3 gpl3 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/g2o/default.nix:41:5:
```
   |
41 |     license = with licenses; [ bsd3 lgpl3 gpl3 ];
   |     ^
```
