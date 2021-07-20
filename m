From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Tue, 20 Jul 2021 21:43:25 +0000
Message-ID: <130847.c883727492@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-883727492
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130847` at 1f60c33a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- deeptools
- python38Packages.datashader
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- spyder

  31 packages failed to build:

- aws-sam-cli <https://gist.github.com/1d4cc7f0f307e718b357776d54e16699>
- gnuk <https://gist.github.com/6cae323082ee0ccec2392c2f02f5e462>
- python38Packages.adext <https://gist.github.com/02b49cb537f4c6ceb20cc9b96e3f42fc>
- python38Packages.alarmdecoder <https://gist.github.com/5346897cd186ab4f52a6a48c3afb100b>
- python38Packages.flower <https://gist.github.com/0459978e982e54b5f7a0d25fe32435d8>
- python38Packages.ipydatawidgets <https://gist.github.com/789b70341c7d497f9505996db61d0a28>
- python38Packages.kmapper <https://gist.github.com/e160c88bad7a10b931e1d1c3a103cf04>
- python38Packages.pyftdi <https://gist.github.com/d21f74c0f1e188e5484074b7c40789b1>
- python38Packages.pyi2cflash <https://gist.github.com/3f38d85dba45f8a8f2d778abf32dc13b>
- python38Packages.pymatgen-lammps <https://gist.github.com/a7db5b8e1a07defd924e0bfe1b404742>
- python38Packages.pyspiflash <https://gist.github.com/847dabe676ee02d49b3b81e545f15ce4>
- python38Packages.robotframework-selenium2library <https://gist.github.com/6a7921024befc2de45bc8c4ddbf3ef45>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/bae599e8cbab61d58f843814b889d0a0>
- python38Packages.robotframework-tools <https://gist.github.com/1dee260b5355e5e987458596efce36e2>
- python38Packages.scikit-tda <https://gist.github.com/6cb9e73c7016fb1c651c3f42debdda77>
- python38Packages.sopel <https://gist.github.com/dfd3729c6ffc5017c369b6ef150b7d80>
- python39Packages.adext <https://gist.github.com/148c8b64c9b3b0997aff80bbf95b15cf>
- python39Packages.alarmdecoder <https://gist.github.com/d989cca83cf4e819fdf0da6dc28be6bb>
- python39Packages.flower <https://gist.github.com/c960cf80eb174f1229d60e3bcd01c15d>
- python39Packages.ipydatawidgets <https://gist.github.com/d4c90822f50831c5265412c61278f857>
- python39Packages.jupyterlab-git <https://gist.github.com/f2088796a79531b27d3289a307129f8b>
- python39Packages.kmapper <https://gist.github.com/3e25b79d173d777423767c1442d798c5>
- python39Packages.nbdime <https://gist.github.com/4d707dae89e6bcfd616610bf1e129441>
- python39Packages.pyftdi <https://gist.github.com/ef381467fd1eb52c703677bc3e4de82d>
- python39Packages.pyi2cflash <https://gist.github.com/8c982b6cc2f8657111ad75e70a2e3f74>
- python39Packages.pymatgen-lammps <https://gist.github.com/7ec6ec8f54210017e88b91abe29af13f>
- python39Packages.pyspiflash <https://gist.github.com/692505cfb8738377d6f2247c36e9f06e>
- python39Packages.robotframework-selenium2library <https://gist.github.com/9940cf8e2105f0e44122eb03fff751ce>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/9628cb7deff0085379960f8405a8acaa>
- python39Packages.robotframework-tools <https://gist.github.com/0eb1c35a3d91e96c191af1cb1969a863>
- python39Packages.sopel <https://gist.github.com/443223d71774e2d90f14d6b26fd05d47>

  99 packages skipped due to time constraints:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- apache-airflow
- awscli2
- cloud-init
- cq-editor
- eliot-tree
- expliot
- flexget
- ...

  203 packages built successfully:

- anki
- ankisyncd
- antfs-cli
- arion
- avell-unofficial-control-center
- cloud-custodian
- cyclonedx-python
- docker-compose
- dt-schema
- g203-led
- gen-oath-safe
- krakenx
- liquidctl (python39Packages.liquidctl)
- matrix-commander
- nbstripout
- opsdroid
- pantalaimon
- pypi2nix
- python38Packages.BlinkStick
- python38Packages.Pweave
- python38Packages.apispec
- python38Packages.aws-sam-translator
- python38Packages.castepxbin
- python38Packages.celery
- python38Packages.cfn-lint
- python38Packages.chart-studio
- python38Packages.cve-bin-tool
- python38Packages.dash
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.facedancer
- python38Packages.flask-appbuilder
- python38Packages.flask-restplus
- python38Packages.geoip2
- python38Packages.greatfet
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jsonmerge
- python38Packages.jsonschema
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyter-telemetry
- python38Packages.jupyter_server
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.lightparam
- python38Packages.liquidctl
- python38Packages.matrix-nio
- python38Packages.mocket
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.moto
- python38Packages.nbclassic
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbformat
- python38Packages.nbmerge
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.nbval
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.openant
- python38Packages.openapi-core
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.phik
- python38Packages.plotly
- python38Packages.pook
- python38Packages.prance
- python38Packages.pygreat
- python38Packages.pymatgen
- python38Packages.pyrsistent
- python38Packages.pyusb
- python38Packages.pyvisa-py
- python38Packages.rachiopy
- python38Packages.rfcat
- python38Packages.robomachine
- python38Packages.robotframework
- python38Packages.robotframework-databaselibrary
- python38Packages.robotframework-requests
- python38Packages.robotframework-sshlibrary
- python38Packages.robotstatuschecker
- python38Packages.robotsuite
- python38Packages.seabreeze
- python38Packages.solo-python
- python38Packages.sphinxcontrib-openapi
- python38Packages.swagger-spec-validator
- python38Packages.ttp
- python38Packages.usbtmc
- python38Packages.vega
- python38Packages.warlock
- python38Packages.webthing
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python38Packages.zigpy-zigate
- python39Packages.BlinkStick
- python39Packages.Pweave
- python39Packages.altair
- python39Packages.apispec
- python39Packages.aws-sam-translator
- python39Packages.castepxbin
- python39Packages.celery
- python39Packages.cfn-lint
- python39Packages.chart-studio
- python39Packages.cve-bin-tool
- python39Packages.dash
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.facedancer
- python39Packages.flask-appbuilder
- python39Packages.flask-restplus
- python39Packages.flask-restx
- python39Packages.geoip2
- python39Packages.greatfet
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jsonmerge
- python39Packages.jsonschema
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyter-telemetry
- python39Packages.jupyter_server
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.lightparam
- python39Packages.matrix-nio
- python39Packages.mocket
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.moto
- python39Packages.nbclassic
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbformat
- python39Packages.nbmerge
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.nbval
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.openant
- python39Packages.openapi-core
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.plotly
- python39Packages.pook
- python39Packages.prance
- python39Packages.pygreat
- python39Packages.pymatgen
- python39Packages.pyrsistent
- python39Packages.pyusb
- python39Packages.pyvisa-py
- python39Packages.rachiopy
- python39Packages.rfcat
- python39Packages.robomachine
- python39Packages.robotframework
- python39Packages.robotframework-databaselibrary
- python39Packages.robotframework-requests
- python39Packages.robotframework-sshlibrary
- python39Packages.robotstatuschecker
- python39Packages.robotsuite
- python39Packages.seabreeze
- python39Packages.solo-python
- python39Packages.sphinxcontrib-openapi
- python39Packages.swagger-spec-validator
- ttp (python39Packages.ttp)
- python39Packages.usbtmc
- python39Packages.vega
- python39Packages.warlock
- python39Packages.webthing
- python39Packages.widgetsnbextension
- python39Packages.zetup
- python39Packages.zigpy-zigate
- qmk-udev-rules
- snakemake
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- streamlit
- tinyprog
- weechatScripts.weechat-matrix
- yubikey-manager

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/qmk/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130847` at 1f60c33a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spyder

  6 packages failed to build:

- python38Packages.pyftdi <https://gist.github.com/0e2df9b923094af40127de6efff15970>
- python38Packages.pyi2cflash <https://gist.github.com/d7c90ee4589a1c6139c7903bae020205>
- python38Packages.pyspiflash <https://gist.github.com/63096c47a59fe230f1a420272de80227>
- python39Packages.pyftdi <https://gist.github.com/5aaf9cfaa4ddeb525172244a795b4cfb>
- python39Packages.pyi2cflash <https://gist.github.com/943ed02943f3e2e682b7729f81b9dc71>
- python39Packages.pyspiflash <https://gist.github.com/8408fa96560910afcae29f811c509383>

  296 packages skipped due to time constraints:

- anki
- ankisyncd
- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- apache-airflow
- arion
- aws-sam-cli
- awscli2
- buildbot (python39Packages.buildbot)
- ...

  53 packages built successfully:

- antfs-cli
- avell-unofficial-control-center
- cyclonedx-python
- fusee-interfacee-tk
- fusee-launcher
- g203-led
- krakenx
- python38Packages.BlinkStick
- python38Packages.apispec
- python38Packages.aws-sam-translator
- python38Packages.cfn-lint
- python38Packages.facedancer
- python38Packages.jsonmerge
- python38Packages.jsonschema
- python38Packages.jupyter-telemetry
- python38Packages.openant
- python38Packages.openapi-schema-validator
- python38Packages.openapi-spec-validator
- python38Packages.prance
- python38Packages.py3buddy
- python38Packages.pygreat
- python38Packages.pyrsistent
- python38Packages.pyusb
- python38Packages.pyvisa-py
- python38Packages.rachiopy
- python38Packages.robotframework
- python38Packages.swagger-spec-validator
- python38Packages.usbtmc
- python38Packages.warlock
- python39Packages.BlinkStick
- python39Packages.apispec
- python39Packages.aws-sam-translator
- python39Packages.cfn-lint
- python39Packages.facedancer
- python39Packages.jsonmerge
- python39Packages.jsonschema
- python39Packages.jupyter-telemetry
- python39Packages.openant
- python39Packages.openapi-schema-validator
- python39Packages.openapi-spec-validator
- python39Packages.prance
- python39Packages.py3buddy
- python39Packages.pygreat
- python39Packages.pyrsistent
- python39Packages.pyusb
- python39Packages.pyvisa-py
- python39Packages.rachiopy
- python39Packages.robotframework
- python39Packages.swagger-spec-validator
- python39Packages.usbtmc
- python39Packages.warlock
- qmk-udev-rules
- tinyprog

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/qmk/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
