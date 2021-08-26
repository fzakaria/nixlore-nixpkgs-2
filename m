From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bleach: 4.0.0 -> 4.1.0
Date: Thu, 26 Aug 2021 11:45:22 +0000
Message-ID: <135771.c906335793@nixpkgs.nixlore.dev>
In-Reply-To: <135771@nixpkgs.nixlore.dev>
References: <135771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135771#issuecomment-906335793
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135771` at 35a74ec2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.datashader
- python39Packages.datashader

  26 packages failed to build:

- python38Packages.apache-airflow <https://gist.github.com/7da5f24ceb8ffd9cb6ce72070f0d64aa>
- python38Packages.ipydatawidgets <https://gist.github.com/dc7d6862e2416f66340022b4c8938a6a>
- python38Packages.jupyterlab-git <https://gist.github.com/6f5ac7f868ead65925e81e88b62b9ea9>
- python38Packages.kmapper <https://gist.github.com/aae4efd5c93b22c2d1e0f3d1012f661a>
- python38Packages.nbdime <https://gist.github.com/2f2933e44667c3e233304312550a6cde>
- python38Packages.qiskit-terra <https://gist.github.com/27b75168de204bfc4d3698f211749351>
- python38Packages.robotframework-tools <https://gist.github.com/fe7af9b0014fb83bd66cbcc2b135cdee>
- python38Packages.scikit-tda <https://gist.github.com/2b8ae723d6dfaf51facfca74bcb78bb2>
- python38Packages.skein <https://gist.github.com/eddd39b815a97959256fb53467e71d97>
- python38Packages.stytra <https://gist.github.com/949f1f07b00cac86f5dc852c0dcaf5e5>
- python38Packages.toggl-cli <https://gist.github.com/855914508e9274db0a097b2b785f8fe1>
- python39Packages.apache-airflow <https://gist.github.com/e3bba106f5ccae037c73daba70c27b99>
- python39Packages.ipydatawidgets <https://gist.github.com/d25d9fe7d969367d745a7e4bca86f887>
- python39Packages.jupyterlab-git <https://gist.github.com/bc7174c3f1295c20da9c7f91ae5e2dfa>
- python39Packages.kmapper <https://gist.github.com/6f7fb10df6c94675b278e1fb86381fc7>
- python39Packages.nbdime <https://gist.github.com/2f6168f1fdaf3148cdbbe01b63fc7b2b>
- python39Packages.qiskit-aer <https://gist.github.com/b442c8aef385b821dbab72eb0124bf7b>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/686963af78e1f1b52c647406c667138d>
- python39Packages.qiskit-ignis <https://gist.github.com/495493842537f6cd53697072a2780c7c>
- python39Packages.qiskit-terra <https://gist.github.com/c71cf2932523df359c892a5ae66f54b5>
- python39Packages.robotframework-tools <https://gist.github.com/86d590b580496f2f246d87e2c4b9ab4e>
- python39Packages.scikit-tda <https://gist.github.com/5324199c65b2d457adcaee47b10e90b5>
- python39Packages.skein <https://gist.github.com/c73189ce1fcfd5d61bbbeb2fbd39cbcc>
- python39Packages.stytra <https://gist.github.com/e6e14d5eff5d9b466f00d5c1f40e5ef6>
- python39Packages.toggl-cli <https://gist.github.com/5b3c1b559a7f9e0f442dc7c477d8b610>
- zerobin <https://gist.github.com/df8b719ea7ff6812c502f205f4f39f85>

  18 packages skipped due to time constraints:

- apache-airflow
- cq-editor
- home-assistant
- jupyter
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- python38Packages.Nikola
- python38Packages.intake
- python38Packages.qiskit
- python38Packages.qiskit-aer
- ...

  141 packages built successfully:

- banking
- check_systemd
- evdevremapkeys
- isso
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- luigi
- mailman-web (python39Packages.mailman-web)
- mnemosyne
- onlykey-agent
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
- python38Packages.papermill
- python38Packages.phik
- python38Packages.postorius
- python38Packages.pypiserver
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135771` at 35a74ec2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  182 packages skipped due to time constraints:

- apache-airflow
- banking
- check_systemd
- cq-editor
- evdevremapkeys
- home-assistant
- ihaskell
- isso
- jupyter
- keepkey_agent (python39Packages.keepkey_agent)
- ...

  8 packages built successfully:

- python38Packages.bleach
- python38Packages.readme
- python38Packages.readme_renderer
- python38Packages.restview
- python39Packages.bleach
- python39Packages.readme
- python39Packages.readme_renderer
- python39Packages.restview
