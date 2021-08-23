From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rehex: 0.3.1 -> 0.3.91
Date: Mon, 23 Aug 2021 16:54:49 +0000
Message-ID: <135437.c903945518@nixpkgs.nixlore.dev>
In-Reply-To: <135437@nixpkgs.nixlore.dev>
References: <135437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135437#issuecomment-903945518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135437` at 4eef8b42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- rehex <https://gist.github.com/fb8daa2f57bfc3d6734d9d3c012a0ce7>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135437` at cd39a842 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rehex

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/rehex/default.nix:49:5:
```
   |
49 |     license = licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'iconutil -c icns -o $@ $(ICONSET)' doesn't match anything in file 'Makefile.osx'
Near pkgs/applications/editors/rehex/default.nix:43:0:
```
   |
43 |     description = "Reverse Engineers' Hex Editor";
   | ^
```
