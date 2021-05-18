From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.stem: fix build with python 3.9
Date: Tue, 18 May 2021 19:06:09 +0000
Message-ID: <123564.c843458059@nixpkgs.nixlore.dev>
In-Reply-To: <123564@nixpkgs.nixlore.dev>
References: <123564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123564#issuecomment-843458059
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123564` at 1a8549b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- electron-cash
- nyx
- onioncircuits
- onionshare
- onionshare-gui
- prometheus-tor-exporter
- python38Packages.stem
- python39Packages.stem
- qutebrowser
- tests.trivial

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stem/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 123564` at 1a8549b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- electron-cash <https://gist.github.com/1869e7d22859677cbbda9191fac82654>
- nyx <https://gist.github.com/16fe5cf62192033d710575c73b58aae8>
- onioncircuits <https://gist.github.com/10033c5e3cbe66f7312e84692bfb5552>
- onionshare <https://gist.github.com/7abb35e81795ddce09512d933b2fedf1>
- onionshare-gui <https://gist.github.com/e87e581c2456119b0559f21e06e9114f>
- prometheus-tor-exporter <https://gist.github.com/f3dd8b1f028691c6b74c6f0635c63a03>
- python38Packages.stem <https://gist.github.com/f08091b2689074058741ad0b3742ed69>
- python39Packages.stem <https://gist.github.com/609c5c86ff094c6f979070071f392718>
- qutebrowser <https://gist.github.com/0324bdba5bd0f0b725cad7b63984e018>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/stem/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
