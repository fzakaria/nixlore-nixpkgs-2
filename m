From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] tk-8_6: fix hash after tcl-8_6 update
Date: Thu, 26 Aug 2021 11:17:27 +0000
Message-ID: <135738.c906315424@nixpkgs.nixlore.dev>
In-Reply-To: <135738@nixpkgs.nixlore.dev>
References: <135738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135738#issuecomment-906315424
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135738` at 0d44dce5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- OVMF-CSM
- cassandra_2_1
- cassandra_2_2
- deeptools
- gtmess
- hydrus
- impressive
- ocropus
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
- python38Packages.foxdot
- python38Packages.ignite
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.ignite
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.thinc
- scribus
- spark
- spring
- springLobby
- yosys-bluespec

  8 packages failed to build:

- helmholtz <https://gist.github.com/36665d517aec1de74b66064cbc91ffe9>
- python38Packages.descartes <https://gist.github.com/ed45a134aacd1a82ce26fcfb674a8250>
- python38Packages.mlxtend <https://gist.github.com/1df41bb1ec21f0782b261d9269da436b>
- python38Packages.trackpy <https://gist.github.com/d72db26056e149f2d688408d64e11a38>
- python39Packages.basemap <https://gist.github.com/992bb844304d942a80f690070f423615>
- python39Packages.descartes <https://gist.github.com/84e0e154611b4c16d88a7e278dd0e355>
- python39Packages.mlxtend <https://gist.github.com/d86c071da5721ca10d103fef2ca5c64b>
- python39Packages.trackpy <https://gist.github.com/d924f83cf0fe48fdbcd6912b6ee4c232>

  582 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-secureBoot
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ...

  126 packages built successfully:

- anki
- cbrowser
- corrscope
- ding
- flatcam
- flent
- fop
- graph-cli
- image-analyzer
- itktcl
- jre8 (jre8_headless)
- maxlib
- mrpeach
- puredata
- puremapping
- pyspread
- python38Packages.Pmw
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.dufte
- python38Packages.fonttools
- python38Packages.genome-collector
- python38Packages.glymur
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.imagecorruptions
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.mplfinance
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.parfive
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.proglog
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-fuzzy
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.spyder-kernels_0_5
- python38Packages.tadasets
- python38Packages.tkinter
- python38Packages.tqdm
- twine (python38Packages.twine)
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.deap
- python39Packages.dufte
- python39Packages.fonttools
- python39Packages.genome-collector
- python39Packages.glymur
- python39Packages.holoviews
- python39Packages.imagecorruptions
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.matplotlib
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mplfinance
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.panel
- python39Packages.parfive
- python39Packages.persim
- python39Packages.proglog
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
- python39Packages.regional
- python39Packages.scapy
- python39Packages.scikit-fuzzy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.spyder-kernels_0_5
- python39Packages.tadasets
- python39Packages.tkinter
- python39Packages.tqdm
- python39Packages.vidstab
- python39Packages.wordcloud
- remind
- spin
- tartube
- tclreadline
- tix
- tk (tk-8_6)
- tkcvs
- uudeview
- vkeybd
- wordnet

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135738` at 0d44dce5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- gtmess
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hydrus
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- ocropus
- odpdown
- opentsdb
- pig
- scribus
- spark

  11 packages failed to build:

- python38Packages.descartes <https://gist.github.com/304d4eb145610d1c94c5bf309954ee73>
- python38Packages.mlxtend <https://gist.github.com/ab86bf237b01950f5ede8cb404e7f09f>
- python38Packages.spyder-kernels_0_5 <https://gist.github.com/8ac39f9907cef85eb2a27d984a67ce70>
- python38Packages.trackpy <https://gist.github.com/a6bd4a39b37a8af435f1c7e955f069fd>
- python39Packages.basemap <https://gist.github.com/95b5dfebe0a4588d7a8bdee07a3d688c>
- python39Packages.descartes <https://gist.github.com/93ea77f087b6a08144bbb98a6cf194d4>
- python39Packages.geopandas <https://gist.github.com/c92e998bf87106a96178def4d173fcbe>
- python39Packages.mlxtend <https://gist.github.com/89c7cb34e95046c56aa12d91f5ad729e>
- python39Packages.osmnx <https://gist.github.com/877e48353574cdfcd84b414d0bb64f52>
- python39Packages.trackpy <https://gist.github.com/5634008dcc10e8a20c65fb836ea12bd2>
- scilab <https://gist.github.com/60f22fdae443fecf0808d3ab90982a4c>

  682 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  132 packages built successfully:

- anki
- cbrowser
- corrscope
- ding
- flent
- fop
- fxlinuxprintutil
- gradle (gradle_7)
- graph-cli
- helmholtz
- image-analyzer
- jre8
- lc3tools
- liberation_ttf (liberation_ttf_v2)
- maxlib
- mnemosyne
- mrpeach
- pdftk
- puredata
- puremapping
- pyspread
- python38Packages.Pmw
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.dufte
- python38Packages.fonttools
- python38Packages.genome-collector
- python38Packages.glymur
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.imagecorruptions
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.mplfinance
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.parfive
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.proglog
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pycocotools
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikit-bio
- python38Packages.scikit-fuzzy
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.tadasets
- python38Packages.tkinter
- python38Packages.tqdm
- twine (python38Packages.twine)
- python38Packages.vidstab
- python38Packages.wordcloud
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.deap
- python39Packages.dufte
- python39Packages.fonttools
- python39Packages.genome-collector
- python39Packages.glymur
- python39Packages.holoviews
- python39Packages.imagecorruptions
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.matplotlib
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mplfinance
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.panel
- python39Packages.parfive
- python39Packages.persim
- python39Packages.proglog
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.scapy
- python39Packages.scikit-fuzzy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.spyder-kernels_0_5
- python39Packages.tadasets
- python39Packages.tkinter
- python39Packages.tqdm
- python39Packages.vidstab
- python39Packages.wordcloud
- remind
- spin
- tartube
- tclreadline
- tix
- tk (tk-8_6)
- tkcvs
- uudeview
- vkeybd
- wordnet
- wyrd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
