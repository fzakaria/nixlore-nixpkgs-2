From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graphviz: 0.19.1 -> 0.20
Date: Wed, 11 May 2022 22:16:06 +0000
Message-ID: <168350.c1124344427@nixpkgs.nixlore.dev>
In-Reply-To: <168350@nixpkgs.nixlore.dev>
References: <168350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168350#issuecomment-1124344427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 168350` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- pepper
- python310Packages.dask-xgboost
- python310Packages.optuna
- python39Packages.dask-xgboost
- python39Packages.optuna

  13 packages failed to build and already failed to build on hydra master:

- apache-airflow: plain log <https://termbin.com/n5cz>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e0276ae0324bdccdfd2069fa90479187/raw/index.html>
- napalm: log was empty
- python310Packages.apache-airflow: log was empty
- python310Packages.augmax: log was empty
- python310Packages.catboost: log was empty
- python310Packages.einops: log was empty
- python310Packages.mapbox: log was empty
- python310Packages.napalm: log was empty
- python310Packages.napalm-hp-procurve: log was empty
- python310Packages.scikit-bio: log was empty
- python310Packages.xgboost: log was empty
- python39Packages.napalm: log was empty
- python39Packages.napalm-hp-procurve: log was empty

  1 package failed to build and are new build failure:

- (python39Packages.apache-airflow): log was empty

167 packages built:

- awslimitchecker
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- cloudflare-dyndns (python39Packages.cloudflare-dyndns)
- cmake-language-server
- commitizen
- cwltool
- flexget
- home-assistant-component-tests.airnow
- home-assistant-component-tests.eafm
- home-assistant-component-tests.github
- home-assistant-component-tests.iqvia
- home-assistant-component-tests.meteo_france
- home-assistant-component-tests.modern_forms
- home-assistant-component-tests.onboarding
- home-assistant-component-tests.openuv
- home-assistant-component-tests.overkiz
- home-assistant-component-tests.profiler
- home-assistant-component-tests.prosegur
- home-assistant-component-tests.radio_browser
- home-assistant-component-tests.roku
- home-assistant-component-tests.roomba
- home-assistant-component-tests.simplisafe
- home-assistant-component-tests.sonos
- home-assistant-component-tests.tesla_wall_connector
- home-assistant-component-tests.toon
- home-assistant-component-tests.velbus
- home-assistant-component-tests.wled
- home-assistant-component-tests.yale_smart_alarm
- ioccheck
- mnemosyne
- poetry2conda (python39Packages.poetry2conda)
- python310Packages.aioeafm
- python310Packages.aiogithubapi
- python310Packages.aiomodernforms
- python310Packages.amqtt
- python310Packages.aria2p
- python310Packages.backoff
- python310Packages.cachecontrol
- python310Packages.censys
- python310Packages.cherrypy
- python310Packages.cloudflare-dyndns
- python310Packages.consonance
- python310Packages.diagrams
- python310Packages.dissononce
- python310Packages.geocachingapi
- python310Packages.graphviz
- python310Packages.hypothesis-auto
- python310Packages.jedi-language-server
- python310Packages.junos-eznc
- python310Packages.meteofrance-api
- python310Packages.mxnet
- python310Packages.objgraph
- python310Packages.pipenv-poetry-migrate
- python310Packages.poetry
- python310Packages.poetry2conda
- python310Packages.pyairnow
- python310Packages.pyalgotrade
- python310Packages.pyiqvia
- python310Packages.pylxd
- python310Packages.pyopenuv
- python310Packages.pyoverkiz
- python310Packages.pyprosegur
- python310Packages.pytm
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python310Packages.radios
- python310Packages.retworkx
- python310Packages.rokuecp
- python310Packages.roombapy
- python310Packages.schema-salad
- python310Packages.simplisafe-python
- python310Packages.skidl
- python310Packages.soco
- python310Packages.streamz
- python310Packages.tesla-wall-connector
- python310Packages.teslajsonpy
- python310Packages.toonapi
- python310Packages.transitions
- python310Packages.velbus-aio
- python310Packages.versionfinder
- python310Packages.volvooncall
- python310Packages.wled
- python310Packages.ws4py
- python310Packages.yalesmartalarmclient
- python310Packages.yowsup
- python39Packages.aioeafm
- python39Packages.aiogithubapi
- python39Packages.aiomodernforms
- python39Packages.amqtt
- python39Packages.aria2p
- python39Packages.augmax
- python39Packages.backoff
- python39Packages.cachecontrol
- python39Packages.catboost
- python39Packages.censys
- python39Packages.cherrypy
- python39Packages.consonance
- python39Packages.diagrams
- python39Packages.dissononce
- python39Packages.einops
- python39Packages.elegy
- python39Packages.geocachingapi
- python39Packages.graphviz
- python39Packages.hypothesis-auto
- python39Packages.jedi-language-server
- python39Packages.junos-eznc
- python39Packages.mapbox
- python39Packages.meteofrance-api
- python39Packages.mxnet
- python39Packages.objgraph
- python39Packages.pipenv-poetry-migrate
- python39Packages.poetry
- python39Packages.pyairnow
- python39Packages.pyalgotrade
- python39Packages.pyiqvia
- python39Packages.pylxd
- python39Packages.pyopenuv
- python39Packages.pyoverkiz
- python39Packages.pyprosegur
- python39Packages.pytm
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra
- python39Packages.radios
- python39Packages.retworkx
- python39Packages.rokuecp
- python39Packages.roombapy
- python39Packages.schema-salad
- python39Packages.scikit-bio
- python39Packages.simplisafe-python
- python39Packages.skidl
- python39Packages.soco
- python39Packages.streamz
- python39Packages.tesla-wall-connector
- python39Packages.teslajsonpy
- python39Packages.toonapi
- python39Packages.transitions
- python39Packages.treex
- python39Packages.velbus-aio
- python39Packages.versionfinder
- python39Packages.volvooncall
- python39Packages.wled
- python39Packages.ws4py
- python39Packages.xgboost
- python39Packages.yalesmartalarmclient
- python39Packages.yowsup
- quark-engine
- sabnzbd
- sambaFull (samba4Full)
- soco-cli
- tebreak
- theharvester
- tribler
