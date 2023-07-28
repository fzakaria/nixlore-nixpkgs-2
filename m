From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix build with clang 16
Date: Fri, 28 Jul 2023 15:30:02 +0000
Message-ID: <245806.c1655889216@nixpkgs.nixlore.dev>
In-Reply-To: <245806@nixpkgs.nixlore.dev>
References: <245806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245806#issuecomment-1655889216
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- python310Packages.cnvkit
- python310Packages.cnvkit.dist
- python311Packages.cnvkit
- python311Packages.cnvkit.dist
- therion
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  5 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- dwarf-fortress-packages.dwarf-therapist
- dwarf-fortress-packages.dwarf-therapist-original

  131 packages built:

- R
- advi
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- asymptote
- auctex
- auctex.tex
- auto-multiple-choice
- blahtexml
- blahtexml.doc
- cddlib
- dblatex
- dblatexFull
- dot2tex (python310Packages.dot2tex)
- dot2tex.dist (python310Packages.dot2tex.dist)
- eclib
- evince
- evince.dev
- evince.devdoc
- gap
- gap-full
- gap-minimal
- gfan
- giac
- giac.doc
- gnu-cobol
- gnu-cobol.bin
- gnu-cobol.dev
- gnu-cobol.lib
- gp2c
- herwig
- kakounePlugins.rep
- latte-integrale
- lcalc
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- manga-cli
- ne
- nuweb
- ocamlPackages.ocaml-r
- pari
- postgresql11JitPackages.plr
- postgresql11Packages.plr
- postgresql12JitPackages.plr
- postgresql12Packages.plr
- postgresql13JitPackages.plr
- postgresql13Packages.plr
- postgresqlJitPackages.plr (postgresql14JitPackages.plr)
- postgresql14Packages.plr
- postgresql15JitPackages.plr
- postgresql15Packages.plr
- pynac
- python310Packages.cypari2
- python310Packages.cypari2.dist
- python310Packages.cysignals
- python310Packages.cysignals.dist
- python310Packages.fpylll
- python310Packages.fpylll.dist
- python310Packages.paranoid-crypto
- python310Packages.paranoid-crypto.dist
- python310Packages.pplpy
- python310Packages.pplpy.dist
- python310Packages.pplpy.doc
- python310Packages.primecountpy
- python310Packages.primecountpy.dist
- python310Packages.pypandoc
- python310Packages.pypandoc.dist
- python310Packages.radian
- python310Packages.radian.dist
- python310Packages.rchitect
- python310Packages.rchitect.dist
- rivet (python310Packages.rivet)
- python310Packages.rpy2
- python310Packages.rpy2.dist
- python310Packages.sphinxcontrib-bayesnet
- python310Packages.sphinxcontrib-bayesnet.dist
- python310Packages.sphinxcontrib-tikz
- python310Packages.sphinxcontrib-tikz.dist
- python310Packages.unstructured
- python310Packages.unstructured.dist
- python311Packages.cypari2
- python311Packages.cypari2.dist
- python311Packages.cysignals
- python311Packages.cysignals.dist
- python311Packages.dot2tex
- python311Packages.dot2tex.dist
- python311Packages.fpylll
- python311Packages.fpylll.dist
- python311Packages.pplpy
- python311Packages.pplpy.dist
- python311Packages.pplpy.doc
- python311Packages.primecountpy
- python311Packages.primecountpy.dist
- python311Packages.pypandoc
- python311Packages.pypandoc.dist
- python311Packages.radian
- python311Packages.radian.dist
- python311Packages.rchitect
- python311Packages.rchitect.dist
- python311Packages.rivet
- python311Packages.rpy2
- python311Packages.rpy2.dist
- python311Packages.sphinxcontrib-bayesnet
- python311Packages.sphinxcontrib-bayesnet.dist
- python311Packages.sphinxcontrib-tikz
- python311Packages.sphinxcontrib-tikz.dist
- python311Packages.unstructured
- python311Packages.unstructured.dist
- rWrapper
- radianWrapper
- sagetex
- sherpa
- singular
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- texlive.combined.scheme-tetex
- thepeg
- vimPlugins.openscad-nvim
- wayback-machine-archiver
- wayback-machine-archiver.dist
- zathura
