From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sieveshell: 0.6 -> 0.7
Date: Fri, 05 Mar 2021 19:52:24 +0000
Message-ID: <115207.c791644679@nixpkgs.nixlore.dev>
In-Reply-To: <115207@nixpkgs.nixlore.dev>
References: <115207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115207#issuecomment-791644679
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115207` at 80e6d98a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.managesieve <https://gist.github.com/010f6b7a5c0dafa48f242f7fc32ed263>
- sieveshell <https://gist.github.com/1b150070a9f20e643adf1ef87e7c8cdb> (python38Packages.managesieve)
- python39Packages.managesieve <https://gist.github.com/079cda71533a22a110c0450b2d6bf0d0>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/managesieve/default.nix:23:5:
```
   |
23 |     license     = with licenses; [ gpl3 psfl ];
   |     ^
```
--------

Result of `nixpkgs-review pr 115207` at 80e6d98a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.managesieve <https://gist.github.com/f3ae75b14858ef7558a232b920376556>
- sieveshell <https://gist.github.com/40ad8f6fd5a236477b5e14089c5539e5> (python38Packages.managesieve)
- python39Packages.managesieve <https://gist.github.com/4e688f582e44d1de113e6db9fcdf0c1f>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/managesieve/default.nix:23:5:
```
   |
23 |     license     = with licenses; [ gpl3 psfl ];
   |     ^
```
