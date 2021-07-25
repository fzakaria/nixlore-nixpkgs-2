From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphviz: 0.16 -> 0.17
Date: Sun, 25 Jul 2021 22:34:06 +0000
Message-ID: <131426.c886267085@nixpkgs.nixlore.dev>
In-Reply-To: <131426@nixpkgs.nixlore.dev>
References: <131426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131426#issuecomment-886267085
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131426` at a57ca294 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- apache-airflow <https://gist.github.com/8ae73890010898d3c754f7d845d9dd23>
- pepper <https://gist.github.com/4788682785359bf42c41e45efdc1f827>
- python38Packages.WSME <https://gist.github.com/91f5f928efc719a7eddb20dc739636ca>
- python38Packages.apache-airflow <https://gist.github.com/6489be7968212b54ca15aa486023a013>
- python38Packages.dask-xgboost <https://gist.github.com/a933ccfb8930eb261490fa92b6ae90e7>
- python38Packages.diagrams <https://gist.github.com/23721d3a4e109f9cc298e44201640aea>
- python39Packages.apache-airflow <https://gist.github.com/b23e23cfdab80af9d4e358a8d8b46eb5>
- python39Packages.dask-xgboost <https://gist.github.com/9bc4987558b21f2eed84240b36618921>
- python39Packages.diagrams <https://gist.github.com/b9107fb2f25b91a06c0b73d54d535486>

  23 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- home-assistant
- libceph
- python38Packages.catboost
- python38Packages.optuna
- python38Packages.pyro-ppl
- python38Packages.qiskit
- ...

  52 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- flexget
- mnemosyne
- python38Packages.amqtt
- python38Packages.cherrypy
- python38Packages.consonance
- python38Packages.dissononce
- python38Packages.graphviz
- python38Packages.hbmqtt
- python38Packages.junos-eznc
- python38Packages.mxnet
- python38Packages.objgraph
- python38Packages.pyalgotrade
- python38Packages.pylxd
- python38Packages.qiskit-terra
- python38Packages.retworkx
- python38Packages.roombapy
- python38Packages.skidl
- python38Packages.soco
- python38Packages.transitions
- python38Packages.ws4py
- python38Packages.xdot
- python38Packages.xgboost
- python38Packages.yowsup
- python39Packages.amqtt
- python39Packages.cherrypy
- python39Packages.consonance
- python39Packages.dissononce
- python39Packages.graphviz
- python39Packages.junos-eznc
- python39Packages.mxnet
- python39Packages.objgraph
- python39Packages.pyalgotrade
- python39Packages.pylxd
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.retworkx
- python39Packages.roombapy
- python39Packages.skidl
- python39Packages.soco
- python39Packages.transitions
- python39Packages.ws4py
- xdot (python39Packages.xdot)
- python39Packages.xgboost
- python39Packages.yowsup
- sabnzbd
- tribler

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
