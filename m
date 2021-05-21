From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.purl: 1.5 -> 1.6
Date: Fri, 21 May 2021 08:43:03 +0000
Message-ID: <123863.c845786573@nixpkgs.nixlore.dev>
In-Reply-To: <123863@nixpkgs.nixlore.dev>
References: <123863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123863#issuecomment-845786573
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123863` at 30e5965f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pytorchWithCuda
- python38Packages.pywick
- python38Packages.rl-coach
- python38Packages.shap
- ...

  3 packages failed to build:

- home-assistant
- python39Packages.jupyterhub <https://gist.github.com/5eb55fa1dce055282bd2594b70f5145b>
- python39Packages.oauthenticator <https://gist.github.com/ce7c9e20f275d6ca7f8aefa963e48bac>

  352 packages skipped due to time constraints:

- ansible (ansible_2_10 ,python38Packages.ansible-base)
- ansible-lint (python38Packages.ansible-lint)
- appdaemon
- apprise (python38Packages.apprise)
- azure-cli
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- check-esxi-hardware
- ...

  71 packages built successfully:

- home-assistant-cli
- pleroma-bot
- python38Packages.abodepy
- python38Packages.censys
- python38Packages.exchangelib
- python38Packages.favicon
- python38Packages.fitbit
- python38Packages.geoip2
- python38Packages.google-auth-oauthlib
- python38Packages.hydrawiser
- python38Packages.influxdb
- python38Packages.jupyterhub
- python38Packages.mock-services
- python38Packages.mwoauth
- python38Packages.myjwt
- python38Packages.nexia
- python38Packages.oauthenticator
- python38Packages.packet-python
- python38Packages.purl
- python38Packages.py-canary
- python38Packages.pyarlo
- python38Packages.pyatmo
- python38Packages.pyflume
- python38Packages.pysonos
- python38Packages.python-binance
- python38Packages.python-jenkins
- python38Packages.pywbem
- python38Packages.requests-mock
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.rxv
- python38Packages.simplehound
- python38Packages.skybellpy
- python38Packages.soco
- python38Packages.swisshydrodata
- python38Packages.yalexs
- python38Packages.zeep
- python39Packages.abodepy
- python39Packages.censys
- python39Packages.exchangelib
- python39Packages.favicon
- python39Packages.fitbit
- python39Packages.geoip2
- python39Packages.google-auth-oauthlib
- python39Packages.hydrawiser
- python39Packages.influxdb
- python39Packages.mock-services
- python39Packages.mwoauth
- python39Packages.myjwt
- python39Packages.nexia
- python39Packages.packet-python
- python39Packages.purl
- python39Packages.py-canary
- python39Packages.pyarlo
- python39Packages.pyatmo
- python39Packages.pyflume
- python39Packages.pysonos
- python39Packages.python-binance
- python39Packages.python-jenkins
- python39Packages.pywbem
- python39Packages.requests-mock
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.rxv
- python39Packages.simplehound
- python39Packages.skybellpy
- python39Packages.soco
- python39Packages.swisshydrodata
- python39Packages.yalexs
- python39Packages.zeep
- streamlink

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
