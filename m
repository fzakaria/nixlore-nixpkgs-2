From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: cap MACOSX_DEPLOYMENT_TARGET at 10.16
Date: Wed, 19 May 2021 22:06:16 +0000
Message-ID: <123729.c844520407@nixpkgs.nixlore.dev>
In-Reply-To: <123729@nixpkgs.nixlore.dev>
References: <123729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123729#issuecomment-844520407
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123729` at 74acf463 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- gnome.gnome-documents
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- k2pdfopt
- ...

  133 packages skipped due to time constraints:

- ViennaRNA (python38Packages.ViennaRNA ,python39Packages.ViennaRNA)
- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- btrbk
- ...

  4 packages built successfully:

- est-sfs
- gsl
- python38Packages.cvxopt
- python39Packages.cvxopt

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gsl/default.nix:21:3:
```
   |
21 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 123729` at b4d5355f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- gnome.gnome-documents
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- herwig
- ...

  6 packages failed to build:

- lush2 <https://gist.github.com/a7f6a307c32d078ab95670b901c634c7>
- python38Packages.qiskit <https://gist.github.com/213fabf63114303537291d7970caf29f>
- python38Packages.qiskit-aer <https://gist.github.com/559084e00a290502cfbd87c51ab450ec>
- python38Packages.qiskit-aqua <https://gist.github.com/9312860595909df5f67a5159a81f8c43>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/881446942ee94599fc6e42a157ad5b09>
- python38Packages.qiskit-ignis <https://gist.github.com/f4c3712a481d738c20cc2720dd38c71d>

  90 packages skipped due to time constraints:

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

  23 packages built successfully:

- ViennaRNA (python38Packages.ViennaRNA ,python39Packages.ViennaRNA)
- clight
- enblend-enfuse
- est-sfs
- gjay
- gsl
- guvcview
- indi-full
- indilib
- ipe
- nip2
- orpie
- pfstools
- python38Packages.cvxopt
- python38Packages.cvxpy
- python38Packages.osqp
- python38Packages.picos
- python39Packages.cvxopt
- python39Packages.cvxpy
- python39Packages.osqp
- python39Packages.picos
- snd
- stellarsolver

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
