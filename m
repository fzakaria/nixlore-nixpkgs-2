From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 2.6 -> 2.7
Date: Thu, 03 Jun 2021 04:52:55 +0000
Message-ID: <125453.c853560586@nixpkgs.nixlore.dev>
In-Reply-To: <125453@nixpkgs.nixlore.dev>
References: <125453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125453#issuecomment-853560586
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125453` at e5e91af0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- k2pdfopt

  1 package failed to build:

- lush2 <https://gist.github.com/6991af4b36bb69a26a930e7e17c6a7d2>

  130 packages skipped due to time constraints:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- btrbk
- calligra
- ...

  9 packages built successfully:

- ViennaRNA (python38Packages.ViennaRNA ,python39Packages.ViennaRNA)
- est-sfs
- gsl
- indilib
- lib2geom
- python38Packages.cvxopt
- python38Packages.picos
- python39Packages.cvxopt
- xaos

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gsl/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
