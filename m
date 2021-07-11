From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] python3Packages.matplotlib: 3.4.1 -> 3.4.2
Date: Sun, 11 Jul 2021 12:31:18 +0000
Message-ID: <129927.c877791708@nixpkgs.nixlore.dev>
In-Reply-To: <129927@nixpkgs.nixlore.dev>
References: <129927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129927#issuecomment-877791708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129927` at 128f849f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- deeptools
- hydrus
- impressive
- odpdown
- opentsdb
- pig
- polymake
- processing
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.ignite
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.textacy
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.python-csxcad
- python39Packages.python-openems
- spark
- spring
- springLobby

  16 packages failed to build:

- python38Packages.dask-image <https://gist.github.com/41e9785c9ea554b772fcfc5776f7775f>
- python38Packages.descartes <https://gist.github.com/5ed3af09c3aca15ba2f098c56477f19f>
- python38Packages.dftfit <https://gist.github.com/c394e1e7c46cb70cab23b3f7aa072358>
- python38Packages.lammps-cython <https://gist.github.com/fb143270d12c199405fc816058cdb8ab>
- python38Packages.mlxtend <https://gist.github.com/5c081b57d51c4259f747b83994944df4>
- python38Packages.pymatgen-lammps <https://gist.github.com/d08f001f491c42fcd7ae3d4eeeb19009>
- python38Packages.rl-coach <https://gist.github.com/505449f1c41c71130a2c972e7fdd9fba>
- python38Packages.scikit-bio <https://gist.github.com/9826fd8931ca20609b4d85d2db2359e8>
- python38Packages.sklearn-deap <https://gist.github.com/88f3ce49bbcab5558e30fa29bd801d3f>
- python38Packages.trackpy <https://gist.github.com/a3567b0f15078222dc2d88755ba47ab3>
- python39Packages.basemap <https://gist.github.com/b54fb63dd9392171f1f26b0d37ba454e>
- python39Packages.dask-image <https://gist.github.com/860c018a018492ab0332a3728c5d3b11>
- python39Packages.descartes <https://gist.github.com/415d6d10ef70087d28efe39f7513b449>
- python39Packages.pymatgen-lammps <https://gist.github.com/d26d74a4032f33f51c8bb43aa1dbd38a>
- python39Packages.rl-coach <https://gist.github.com/a64d5737a380204321d7629c1dccd5fb>
- python39Packages.trackpy <https://gist.github.com/c8b521950e05de8f833f19147549144c>

  312 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alloy (alloy5)
- alloy4
- antlr
- antlr3 (antlr3_5)
- antlr3_4
- ...

  153 packages built successfully:

- anki
- ankisyncd
- asciidoc-full-with-plugins
- corrscope
- datasette (python38Packages.datasette)
- evillimiter
- fdroidserver
- flatcam
- flent
- fop
- graph-cli
- igraph
- image-analyzer
- jre8 (jre8_headless)
- mavproxy
- mnemosyne
- pyspread
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.asdf
- python38Packages.ase
- python38Packages.bayespy
- python38Packages.booleanoperations
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.defcon
- python38Packages.dnachisel
- python38Packages.dufte
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.glymur
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.hyppo
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.markdown-it-py
- python38Packages.matplotlib
- python38Packages.mdit-py-plugins
- python38Packages.memory_profiler
- python38Packages.mplfinance
- python38Packages.mutatormath
- python38Packages.nbsmoke
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.psautohint
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.python-igraph
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-fuzzy
- python38Packages.scikit-tda
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.skidl
- python38Packages.slicedimage
- spyder (python38Packages.spyder)
- python38Packages.spyder-kernels_0_5
- python38Packages.spyder_3
- python38Packages.sunpy
- python38Packages.tadasets
- python38Packages.ufoprocessor
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.booleanoperations
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.datasette
- python39Packages.deap
- python39Packages.defcon
- python39Packages.dufte
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.glymur
- python39Packages.gpy
- python39Packages.gpyopt
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.ipydatawidgets
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.markdown-it-py
- python39Packages.matplotlib
- python39Packages.mdit-py-plugins
- python39Packages.memory_profiler
- python39Packages.mplfinance
- python39Packages.mutatormath
- python39Packages.nbsmoke
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.pims
- python39Packages.pint
- python39Packages.psautohint
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pyspice
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.python-igraph
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.scapy
- python39Packages.scikit-fuzzy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.skidl
- python39Packages.slicedimage
- python39Packages.spyder-kernels_0_5
- python39Packages.spyder_3
- python39Packages.tadasets
- python39Packages.ufoprocessor
- python39Packages.vidstab
- python39Packages.wordcloud
- scfbuild
- tartube
- visidata
- xits-math

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/matplotlib/default.nix:84:0:
```
   |
84 |     description = "Python plotting library, making publication quality plots";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129927` at 128f849f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hydrus
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- opentsdb
- pig
- processing
- spark

  21 packages failed to build:

- python38Packages.descartes <https://gist.github.com/e5a97aed31ca544297544e106dcc4b8b>
- python38Packages.dftfit <https://gist.github.com/143b9e6f840f8de1cc48ebf3108e016f>
- python38Packages.kmapper <https://gist.github.com/387189628552325cbefc5e48d4db1b2d>
- python38Packages.lammps-cython <https://gist.github.com/44d6e903662793f0921545299327299a>
- python38Packages.mlxtend <https://gist.github.com/b2d2e1acfb36d65d208ae4a64a178100>
- python38Packages.pymatgen-lammps <https://gist.github.com/b483a183cf3ee707a21c3eae6286d87e>
- python38Packages.python-igraph <https://gist.github.com/75ba6e7be2a7955eb5475a0f5d470b25>
- python38Packages.rl-coach <https://gist.github.com/6a539b9e234cdde3dc411f0885a877b8>
- python38Packages.scikit-tda <https://gist.github.com/bfd973a08ff1907e3474fd25186d13b0>
- python38Packages.sklearn-deap <https://gist.github.com/cae76e0fd0bbd1b8ce8da385d970f0dd>
- python38Packages.textacy <https://gist.github.com/24cd888cf4e667bd891f1b689436837f>
- python38Packages.trackpy <https://gist.github.com/ee93cec687b43104ffa8fdf1b3847526>
- python39Packages.basemap <https://gist.github.com/b1ee0924cd2050ebfde7a816ee10652a>
- python39Packages.descartes <https://gist.github.com/72ead1cff84e6a280b649128996cd5ff>
- python39Packages.geopandas <https://gist.github.com/fb1a128ea005be240b1c8a6495ae48b0>
- python39Packages.mlxtend <https://gist.github.com/11fa685396258a971b4d9e9127554fc4>
- python39Packages.osmnx <https://gist.github.com/662920d8439ba2d6c0459884cff27b8e>
- python39Packages.pymatgen-lammps <https://gist.github.com/e938b8dd24c6c30273ba67d11e23295e>
- python39Packages.rl-coach <https://gist.github.com/1f269b7d4b55f5208d532b77cccd4cfd>
- python39Packages.sklearn-deap <https://gist.github.com/749996a27aa2494cbf93bc8046558ebc>
- python39Packages.trackpy <https://gist.github.com/8a1a4ab6ae6fac9dd19b2f93986aa260>

  388 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alloy (alloy5)
- alloy4
- antlr
- antlr3 (antlr3_5)
- antlr3_4
- ...

  161 packages built successfully:

- anki
- ankisyncd
- asciidoc-full-with-plugins
- corrscope
- datasette (python38Packages.datasette)
- deeptools
- evillimiter
- fdroidserver
- flatcam
- flent
- fop
- graph-cli
- igraph
- image-analyzer
- jre8
- liberation-sans-narrow
- liberation_ttf (liberation_ttf_v2)
- mavproxy
- mnemosyne
- psrecord
- pyspread
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.booleanoperations
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.defcon
- python38Packages.dufte
- python38Packages.fipy
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.glymur
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.markdown-it-py
- python38Packages.matplotlib
- python38Packages.mdit-py-plugins
- python38Packages.memory_profiler
- python38Packages.mplfinance
- python38Packages.mutatormath
- python38Packages.nbsmoke
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.psautohint
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-bio
- python38Packages.scikit-fuzzy
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.skidl
- python38Packages.slicedimage
- python38Packages.spyder-kernels_0_5
- python38Packages.spyder_3
- python38Packages.tadasets
- python38Packages.ufoprocessor
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.booleanoperations
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.dask-image
- python39Packages.datasette
- python39Packages.deap
- python39Packages.defcon
- python39Packages.dufte
- python39Packages.fipy
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.glymur
- python39Packages.gpy
- python39Packages.gpyopt
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.ipydatawidgets
- python39Packages.ipympl
- python39Packages.kmapper
- python39Packages.lightning
- python39Packages.markdown-it-py
- python39Packages.matplotlib
- python39Packages.mdit-py-plugins
- python39Packages.memory_profiler
- python39Packages.mplfinance
- python39Packages.mutatormath
- python39Packages.nbsmoke
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.persim
- python39Packages.pims
- python39Packages.pint
- python39Packages.psautohint
- python39Packages.pyalgotrade
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pyspice
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.python-csxcad
- python39Packages.python-igraph
- python39Packages.python-openems
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.ripser
- python39Packages.scapy
- python39Packages.scikit-bio
- python39Packages.scikit-fuzzy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.skidl
- python39Packages.slicedimage
- python39Packages.spyder-kernels_0_5
- python39Packages.spyder_3
- python39Packages.tadasets
- python39Packages.ufoprocessor
- python39Packages.vidstab
- python39Packages.wordcloud
- scfbuild
- tartube
- visidata
- xits-math

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/matplotlib/default.nix:84:0:
```
   |
84 |     description = "Python plotting library, making publication quality plots";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
