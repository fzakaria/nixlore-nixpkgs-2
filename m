From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffcall: 2.1 -> 2.2
Date: Thu, 29 Jul 2021 13:52:16 +0000
Message-ID: <111207.c889162668@nixpkgs.nixlore.dev>
In-Reply-To: <111207@nixpkgs.nixlore.dev>
References: <111207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111207#issuecomment-889162668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 111207` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml
- openems
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.python-csxcad
- python39Packages.python-openems

  2 packages failed to build and are new build failures:

- clisp-tip: log was empty
- manim: log was empty

136 packages built:

- afterstep
- alsa-tools
- apostrophe
- bumblebee
- clisp
- crowbar
- csound
- csound-qt
- cubicsdr
- dillo
- ensemble-chorus
- eureka-editor
- exrdisplay
- faust2csound
- fldigi
- fllog
- flmsg
- flpsed
- flrig
- fltk (fltk13)
- fltk14
- flwrap
- gama
- giac-with-xcas
- giada
- gmsh
- gnss-sdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gqrx
- gtk-server
- hyper-haskell
- ja2-stracciatella
- jwm-settings-manager
- libffcall
- librsb
- limesuite
- liquidwar
- lmms
- minc_widgets
- mup
- ne
- new-session-manager
- nuweb
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.level-set
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.parallel
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.sparsersb
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tisean
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- paulstretch
- posterazor
- pothos
- python38Packages.fipy
- python38Packages.soapysdr-with-plugins
- python39Packages.fipy
- python39Packages.soapysdr-with-plugins
- qradiolink
- rakarrack
- rtl_433
- sdrangel
- seaview
- soapysdr-with-plugins
- solfege
- texlive.combined.scheme-full
- texlive.combined.scheme-medium
- tigervnc
- urh
- virtualgl
- virtualglLib
- welle-io
- xautoclick
- yoshimi
- zettlr
- zynaddsubfx-fltk

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

afterstep:

warning: unknown setting 'extra-trusted-public-keys'
When evaluating attribute ‘afterstep’:
warning: attribute-typo
A likely typo in the `sourceName` argument was found, did you mean `sourceRoot`?

Near pkgs/applications/window-managers/afterstep/default.nix:13:3:
```
   |
13 |   sourceName = "AfterStep-${version}";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/afterstep/default.nix:54:5:
```
   |
54 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
