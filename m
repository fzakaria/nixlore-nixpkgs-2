From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Mon, 12 Jul 2021 15:30:49 +0000
Message-ID: <89929.c878377415@nixpkgs.nixlore.dev>
In-Reply-To: <89929@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#issuecomment-878377415
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 89929` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- crowbar
- eureka-editor
- giada
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.osmosdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- octave-jit
- rtl_433
- welle-io

  2 packages failed to build:

- librsb
- octaveFull

  7 packages built:

- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk14
- fltk14-minimal
- gama
- minc_widgets
- octave

Failures are either also present on Hydra (librsb, octaveFull) or due to at-first-glance unrelated issues? ~~I'll take a closer look when I have more time.~~ Ran again and got radically different results :shrug:? Would appreciate another review on this platform.

---

Result of `nixpkgs-review pr 89929` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- giada
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- octave-jit
- openems
- python38Packages.fipy
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.fipy
- python39Packages.python-csxcad
- python39Packages.python-openems

  1 package failed to build:

- zynaddsubfx-fltk

  55 packages built:

- afterstep
- alsa-tools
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
- fltk-minimal (fltk13-minimal)
- fltk14
- fltk14-minimal
- fltrator
- flwrap
- gama
- giac-with-xcas
- gnss-sdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gqrx
- jwm-settings-manager
- librsb
- limesuite
- liquidwar
- minc_widgets
- mup
- octave
- octavePackages.audio
- paulstretch
- posterazor
- pothos
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- rakarrack
- rtl_433
- sdrangel
- seaview
- soapysdr-with-plugins
- solfege
- tigervnc
- urh
- virtualgl
- virtualglLib
- xautoclick
- yoshimi

~~Will investigate failures.~~ Seems to have been a temporary problem? [`zynaddsubfx-fltk` also fails on Hydra](https://hydra.nixos.org/build/147139324) so seems fine to me.

---

Result of `nixpkgs-review pr 89929` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml

  135 packages built:

- afterstep
- alsa-tools
- bumblebee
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
- fltk-minimal (fltk13-minimal)
- fltk14
- fltk14-minimal
- fltrator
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
- hyper-haskell
- ja2-stracciatella
- jwm-settings-manager
- librsb
- limesuite
- liquidwar
- lmms
- minc_widgets
- mup
- new-session-manager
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
- openems
- paulstretch
- posterazor
- pothos
- python38Packages.fipy
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.soapysdr-with-plugins
- python39Packages.fipy
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.soapysdr-with-plugins
- qradiolink
- rakarrack
- rtl_433
- sdrangel
- seaview
- soapysdr-with-plugins
- solfege
- tigervnc
- urh
- virtualgl
- virtualglLib
- welle-io
- xautoclick
- yoshimi
- zynaddsubfx-fltk
