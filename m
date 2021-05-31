From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] python3Packages.purl: 1.5 -> 1.6
Date: Mon, 31 May 2021 02:34:59 +0000
Message-ID: <125010.c851125958@nixpkgs.nixlore.dev>
In-Reply-To: <125010@nixpkgs.nixlore.dev>
References: <125010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125010#issuecomment-851125958
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125010` at 046d6c14 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python38Packages.ignite
- python38Packages.pytorchWithCuda
- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python39Packages.ignite
- python39Packages.pytorchWithCuda
- python39Packages.tensorflowWithCuda

  4 packages failed to build:

- python38Packages.zeep <https://gist.github.com/3ae00a00e16720400cf60ff1fe1b4557>
- python39Packages.jupyterhub <https://gist.github.com/7b6cac4852247b002286b40a4e0fb28b>
- python39Packages.oauthenticator <https://gist.github.com/14c16a60440614aebecf1822e642621f>
- python39Packages.zeep <https://gist.github.com/e945f90bba1d037da851c51fabdef98d>

  369 packages skipped due to time constraints:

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

  70 packages built successfully:

- home-assistant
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
- streamlink

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
