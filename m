From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libewf: 20201210 -> 20201230
Date: Sun, 07 Feb 2021 16:38:02 +0000
Message-ID: <112312.c774705047@nixpkgs.nixlore.dev>
In-Reply-To: <112312@nixpkgs.nixlore.dev>
References: <112312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112312#issuecomment-774705047
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112312` at 21de5708 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- libewf <https://gist.github.com/031ab6da6c8e77ad018f831c36cba1f4>
- python37Packages.r2pipe <https://gist.github.com/da59c04b990a2605a23eaa704e6800ec>
- python38Packages.r2pipe <https://gist.github.com/4aa819ea1525c5bc8eee569d4ca2db1f>
- python39Packages.r2pipe <https://gist.github.com/9a48ab95051dc88666a87f7757f27ac6>
- r2-for-cutter <https://gist.github.com/75dbed94f2551b8653a807d2c9b823be>
- radare2 <https://gist.github.com/ebecff5dc8b4139bc3bfcb3964ab746a>
- sleuthkit <https://gist.github.com/7146cadd9627301f3a9b9825763a7274>
- testdisk <https://gist.github.com/006651bf409d24f6e47833c59b33f8f7>
- testdisk-qt <https://gist.github.com/ee2c28137a1b8b6ada9b0eb34b65ae8f>

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libewf/default.nix:18:5:
```
   |
18 |     license = lib.licenses.lgpl3;
   |     ^
```
