From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: wrap all time-dependent commands with faketime
Date: Tue, 25 Apr 2023 13:58:06 +0000
Message-ID: <227873.c1521838199@nixpkgs.nixlore.dev>
In-Reply-To: <227873@nixpkgs.nixlore.dev>
References: <227873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227873#issuecomment-1521838199
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disregard this, nix was killed by the oom-killer, the results are bogus

Result of `nixpkgs-review pr 227873` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spark2
- spark_2_4

  108 packages failed to build:

- apostrophe
- bluespec
- bluespec.doc
- diffoscope
- diffoscope.dist
- diffoscope.man
- digikam
- eclib
- gap
- gap-full
- giac
- giac-with-xcas
- giac.doc
- haskellPackages.H
- haskellPackages.H.doc
- haskellPackages.ihaskell-inline-r
- haskellPackages.ihaskell-inline-r.doc
- haskellPackages.inline-r
- haskellPackages.inline-r.doc
- herwig
- hugin
- lcalc
- manim
- manim.dist
- migraphx
- miopen (miopen-hip)
- miopen.doc (miopen-hip.doc)
- mitscheme
- mitschemeX11
- ne
- polymake
- postgresql11JitPackages.plr
- postgresql11Packages.plr
- postgresql12JitPackages.plr
- postgresql12Packages.plr
- postgresql13JitPackages.plr
- postgresql13Packages.plr
- postgresqlJitPackages.plr (postgresql14JitPackages.plr)
- postgresqlPackages.plr (postgresql14Packages.plr)
- postgresql15JitPackages.plr
- postgresql15Packages.plr
- pynac
- python310Packages.cnvkit
- python310Packages.cnvkit.dist
- python310Packages.cypari2
- python310Packages.cypari2.dist
- python310Packages.cysignals
- python310Packages.cysignals.dist
- python310Packages.fpylll
- python310Packages.fpylll.dist
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python310Packages.paranoid-crypto
- python310Packages.paranoid-crypto.dist
- python310Packages.pplpy
- python310Packages.pplpy.dist
- python310Packages.pplpy.doc
- python310Packages.primecountpy
- python310Packages.primecountpy.dist
- python310Packages.radian
- python310Packages.radian.dist
- python310Packages.rchitect
- python310Packages.rchitect.dist
- python310Packages.rpy2
- python310Packages.rpy2.dist
- python311Packages.cnvkit
- python311Packages.cnvkit.dist
- python311Packages.cypari2
- python311Packages.cypari2.dist
- python311Packages.cysignals
- python311Packages.cysignals.dist
- python311Packages.fpylll
- python311Packages.fpylll.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python311Packages.paranoid-crypto
- python311Packages.paranoid-crypto.dist
- python311Packages.pplpy
- python311Packages.pplpy.dist
- python311Packages.pplpy.doc
- python311Packages.primecountpy
- python311Packages.primecountpy.dist
- python311Packages.radian
- python311Packages.radian.dist
- python311Packages.rchitect
- python311Packages.rchitect.dist
- python311Packages.rpy2
- python311Packages.rpy2.dist
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- sherpa
- singular
- spark (spark3 ,spark_3_2)
- spark_3_1
- spring
- springLobby
- sympow
- tests.pkg-config.defaultPkgConfigPackages.tests-combined
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yosys-bluespec

  95 packages built:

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
- clevis
- clevis.man
- dblatex
- dblatexFull
- denemo
- disorderfs
- dot2tex (python310Packages.dot2tex)
- dot2tex.dist (python310Packages.dot2tex.dist)
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original
- enblend-enfuse
- frescobaldi
- frescobaldi.dist
- gap-minimal
- gfan
- gnu-cobol
- gnu-cobol.bin
- gnu-cobol.dev
- gnu-cobol.lib
- golden-cheetah-bin
- gp2c
- ipe
- rep (kakounePlugins.rep)
- latte-integrale
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- miopen-opencl
- miopen-opencl.doc
- miopengemm
- miopengemm.doc
- nuweb
- openmolcas
- paperwork
- paperwork.dist
- pari
- python310Packages.pypandoc
- python310Packages.pypandoc.dist
- rivet (python310Packages.rivet)
- python310Packages.sphinxcontrib-bayesnet
- python310Packages.sphinxcontrib-bayesnet.dist
- python310Packages.sphinxcontrib-tikz
- python310Packages.sphinxcontrib-tikz.dist
- python311Packages.dot2tex
- python311Packages.dot2tex.dist
- python311Packages.pypandoc
- python311Packages.pypandoc.dist
- python311Packages.rivet
- python311Packages.sphinxcontrib-bayesnet
- python311Packages.sphinxcontrib-bayesnet.dist
- python311Packages.sphinxcontrib-tikz
- python311Packages.sphinxcontrib-tikz.dist
- rdc
- rdc.doc
- rocdbgapi
- rocdbgapi.doc
- rocr-debug-agent
- rocwmma
- rocwmma.doc
- sagetex
- skribilo
- solfege
- tang
- tang.man
- tests.pkg-config.defaultPkgConfigPackages.libR
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- texlive.combined.scheme-tetex
- texmacs
- thepeg
- wayback-machine-archiver
- wayback-machine-archiver.dist
- zettlr
