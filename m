From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herwig: 7.2.1 -> 7.2.2
Date: Wed, 24 Feb 2021 05:25:55 +0000
Message-ID: <114205.c784788305@nixpkgs.nixlore.dev>
In-Reply-To: <114205@nixpkgs.nixlore.dev>
References: <114205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114205#issuecomment-784788305
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114205` at 116108e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- herwig

  1 package built:

- thepeg <https://gist.github.com/4e9b16b50f8838c6c16ef21c37b75fe2>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/herwig/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/thepeg/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114205` at 116108e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- herwig <https://gist.github.com/628e157a4b911cdaa6141e55330674f2>
- thepeg <https://gist.github.com/46f1875bdef89680bd0eb61ba5d8cead>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/herwig/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/thepeg/default.nix:25:5:
```
   |
25 |     license = licenses.gpl3;
   |     ^
```
