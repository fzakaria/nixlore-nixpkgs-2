From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bleach: 3.3.0 -> 3.3.1
Date: Sun, 01 Aug 2021 22:04:25 +0000
Message-ID: <132344.c890593744@nixpkgs.nixlore.dev>
In-Reply-To: <132344@nixpkgs.nixlore.dev>
References: <132344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132344#issuecomment-890593744
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132344` at 784b32d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.datashader
- python39Packages.datashader

  23 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/3854b52ae714f73bd4b08fd824ec774b>
- python38Packages.ipydatawidgets <https://gist.github.com/5d33a78d64f31f4a45bff8c96ae0b4e8>
- python38Packages.jupyterlab-git <https://gist.github.com/b36318ab80e31915c195fa860541c7c1>
- python38Packages.kmapper <https://gist.github.com/a64d376343ee955d62bd6ec74cf4c8e4>
- python38Packages.nbdime <https://gist.github.com/0b65f45ce928c9518f893ee6dee69e3b>
- python38Packages.qiskit-terra <https://gist.github.com/958208f934532dbb48bfe493d7501d27>
- python38Packages.robotframework-tools <https://gist.github.com/6e8410602a67c0e1b809e11c7cc22cdb>
- python38Packages.skein <https://gist.github.com/879c73e2734771fc221c9a2d87d9b9b6>
- python38Packages.stytra <https://gist.github.com/a890c9f28fe05f21b8c302e59cf8d134>
- python38Packages.toggl-cli <https://gist.github.com/3eb24169e8dc8e42919360e4c680bd23>
- python39Packages.apache-airflow <https://gist.github.com/6cd3ea6ad99a9c8bcc570ca2caeb3847>
- python39Packages.ipydatawidgets <https://gist.github.com/fcced543690b9c76b5271662bf854341>
- python39Packages.jupyterlab-git <https://gist.github.com/082d20715a23ef4d23dd5cdf2226a506>
- python39Packages.kmapper <https://gist.github.com/c5c57a0a8b8dc29169537b0251781d66>
- python39Packages.nbdime <https://gist.github.com/0a025ee38cb0ecfb08057a789e7bf01b>
- python39Packages.qiskit-aer <https://gist.github.com/ebe2df0ab01b6af4897a86f1817ce2e8>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/83fff356b35ddea8d24423b68713417a>
- python39Packages.qiskit-ignis <https://gist.github.com/0a6bdff81bcf6fcfe54d70e9032a2e1d>
- python39Packages.qiskit-terra <https://gist.github.com/26a2428388a0427b45761ce62d500dbe>
- python39Packages.robotframework-tools <https://gist.github.com/32f87cdc03743b3bdb3736f336f36807>
- python39Packages.skein <https://gist.github.com/0505de3ebe7c44ac7110319129d5067f>
- python39Packages.stytra <https://gist.github.com/f91f970943b0778f480eec5b845306b8>
- python39Packages.toggl-cli <https://gist.github.com/f8fbb5a274bbe4f991f6a5f010c1f524>

  20 packages skipped due to time constraints:

- apache-airflow
- cq-editor
- home-assistant
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- python38Packages.Nikola
- python38Packages.intake
- python38Packages.pypiserver
- python38Packages.qiskit
- python38Packages.qiskit-aer
- ...

  143 packages built successfully:

- banking
- check_systemd
- evdevremapkeys
- isso
- jupyter
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- luigi
- mailman-web (python39Packages.mailman-web)
- mnemosyne
- opsdroid
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.batchspawner
- python38Packages.bleach
- python38Packages.cufflinks
- python38Packages.dockerspawner
- python38Packages.fints
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyter_server
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.keepkey_agent
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.mailman-web
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.nagiosplugin
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.ndjson
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.opensimplex
- python38Packages.papermill
- python38Packages.phik
- python38Packages.postorius
- python38Packages.python-daemon
- python38Packages.readme
- python38Packages.readme_renderer
- python38Packages.restview
- python38Packages.salmon-mail
- python38Packages.spyder
- python38Packages.trezor_agent
- python38Packages.twine
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.batchspawner
- python39Packages.bleach
- python39Packages.cufflinks
- python39Packages.dockerspawner
- python39Packages.fints
- python39Packages.gtts
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.libagent
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.nagiosplugin
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.ndjson
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.opensimplex
- python39Packages.papermill
- python39Packages.phik
- python39Packages.postorius
- python39Packages.python-daemon
- python39Packages.readme
- python39Packages.readme_renderer
- python39Packages.restview
- python39Packages.salmon-mail
- trezor_agent (python39Packages.trezor_agent)
- twine (python39Packages.twine)
- python39Packages.vega
- python39Packages.widgetsnbextension
- python39Packages.zetup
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
- sublime-music
- wlc
- zerobin

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132344` at 784b32d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/dafa21c6f9019a17e40ad287b60ff58e>
- python38Packages.ipydatawidgets <https://gist.github.com/72125d00c203211e970858322258ea90>
- python38Packages.jupyterlab-git <https://gist.github.com/d0eb6ae7d50f19944f0c5a853751e7c4>
- python38Packages.nbdime <https://gist.github.com/7e217c5917575769af1680f8a00f49e4>
- python38Packages.robotframework-tools <https://gist.github.com/64308f23e1cad8e886c7294baaf60f87>
- python38Packages.skein <https://gist.github.com/d568836ad3ff4be21740f1222ff799ed>
- python38Packages.toggl-cli <https://gist.github.com/500b407f7d85d041b2e490bd8aed17d1>
- python39Packages.apache-airflow <https://gist.github.com/26b22d1747bbf4a851b412e1589bd051>
- python39Packages.ipydatawidgets <https://gist.github.com/3fc4d3bc098a38c1324f44d585eef9c2>
- python39Packages.jupyterlab-git <https://gist.github.com/e96d0aa62359233a90b7d376063888ff>
- python39Packages.nbdime <https://gist.github.com/25c707e0ade03a83f134134518124e67>
- python39Packages.robotframework-tools <https://gist.github.com/27737d1e69f0b8492c04b644a6aae818>
- python39Packages.skein <https://gist.github.com/fefee07086f200d1e648659a726ad932>
- python39Packages.toggl-cli <https://gist.github.com/a0fde02442e1e275c3b74374b4f2d020>

  25 packages skipped due to time constraints:

- apache-airflow
- cq-editor
- home-assistant
- ihaskell
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- python38Packages.Nikola
- python38Packages.datashader
- python38Packages.intake
- python38Packages.pypiserver
- ...

  152 packages built successfully:

- banking
- check_systemd
- evdevremapkeys
- isso
- jupyter
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- luigi
- mailman-web (python39Packages.mailman-web)
- mnemosyne
- opsdroid
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.batchspawner
- python38Packages.bleach
- python38Packages.cufflinks
- python38Packages.dockerspawner
- python38Packages.fints
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyter_server
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.keepkey_agent
- python38Packages.kmapper
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.mailman-web
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.nagiosplugin
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.ndjson
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.opensimplex
- python38Packages.papermill
- python38Packages.phik
- python38Packages.postorius
- python38Packages.python-daemon
- python38Packages.qiskit-terra
- python38Packages.readme
- python38Packages.readme_renderer
- python38Packages.restview
- python38Packages.salmon-mail
- python38Packages.spyder
- python38Packages.stytra
- python38Packages.trezor_agent
- python38Packages.twine
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.batchspawner
- python39Packages.bleach
- python39Packages.cufflinks
- python39Packages.dockerspawner
- python39Packages.fints
- python39Packages.gtts
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.libagent
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.nagiosplugin
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.ndjson
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.opensimplex
- python39Packages.papermill
- python39Packages.phik
- python39Packages.postorius
- python39Packages.python-daemon
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.readme
- python39Packages.readme_renderer
- python39Packages.restview
- python39Packages.salmon-mail
- python39Packages.stytra
- trezor_agent (python39Packages.trezor_agent)
- twine (python39Packages.twine)
- python39Packages.vega
- python39Packages.widgetsnbextension
- python39Packages.zetup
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
- sublime-music
- wlc
- zerobin

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
