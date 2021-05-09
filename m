From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjwt: disable failing test for 1.7.1
Date: Sun, 09 May 2021 20:12:17 +0000
Message-ID: <122380.c835877881@nixpkgs.nixlore.dev>
In-Reply-To: <122380@nixpkgs.nixlore.dev>
References: <122380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122380#issuecomment-835877881
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122380` at 2ee56622 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- bareos
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.python-smarttub
- python38Packages.pytorchWithCuda
- python38Packages.rl-coach
- ...

  8 packages failed to build:

- python38Packages.djangorestframework-jwt <https://gist.github.com/1c320e201cbb03cd235e0ae666d99769>
- python38Packages.flask-appbuilder <https://gist.github.com/683c212a194ab5e1d6c9a54072805ccf>
- python38Packages.globus-sdk <https://gist.github.com/8ff160b82e08fedfa63018a7ef371e59>
- python38Packages.twilio <https://gist.github.com/a07a9a1c4317b5c85f9ddca15d314ff7>
- python39Packages.djangorestframework-jwt <https://gist.github.com/9966e00f660e143a8903e2b9300eb467>
- python39Packages.flask-appbuilder <https://gist.github.com/cb4ec7002cf29bf22bb11117f23371fb>
- python39Packages.globus-sdk <https://gist.github.com/dfe2e54f2bb80508ba417176f7100451>
- python39Packages.twilio <https://gist.github.com/5a14c419350cda727a18ecdb853654b3>

  339 packages skipped due to time constraints:

- apache-airflow
- appdaemon
- apprise (python38Packages.apprise)
- azure-cli
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- breezy (python38Packages.breezy)
- cabal2nix
- ...

  89 packages built successfully:

- alerta-server
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- cligh
- cloud-init
- eolie
- mathlibtools (python38Packages.mathlibtools)
- matrix-synapse
- pleroma-bot
- python38Packages.PyGithub
- python38Packages.adal
- python38Packages.atlassian-python-api
- python38Packages.azure-core
- python38Packages.azure-datalake-store
- python38Packages.azure-identity
- python38Packages.azure-storage-blob
- python38Packages.criticality-score
- python38Packages.discogs_client
- python38Packages.django-oauth-toolkit
- python38Packages.djangorestframework-simplejwt
- python38Packages.exchangelib
- python38Packages.flask-jwt-extended
- python38Packages.gidgethub
- python38Packages.google-auth-oauthlib
- python38Packages.homepluscontrol
- python38Packages.jupyterhub
- python38Packages.keep
- python38Packages.kubernetes
- python38Packages.lazr-restfulclient
- python38Packages.msal
- python38Packages.msal-extensions
- python38Packages.msrest
- python38Packages.msrestazure
- python38Packages.mwoauth
- python38Packages.oauthenticator
- python38Packages.oauthlib
- python38Packages.ondilo
- python38Packages.pyatmo
- python38Packages.pyflume
- python38Packages.pyfxa
- python38Packages.pyjwt
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.webexteamssdk
- python39Packages.PyGithub
- python39Packages.adal
- python39Packages.atlassian-python-api
- python39Packages.azure-core
- python39Packages.azure-datalake-store
- python39Packages.azure-identity
- python39Packages.azure-storage-blob
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.criticality-score
- python39Packages.discogs_client
- python39Packages.django-oauth-toolkit
- python39Packages.djangorestframework-simplejwt
- python39Packages.exchangelib
- python39Packages.flask-jwt-extended
- python39Packages.gidgethub
- python39Packages.google-auth-oauthlib
- python39Packages.homepluscontrol
- python39Packages.jupyterhub
- python39Packages.keep
- python39Packages.kubernetes
- python39Packages.lazr-restfulclient
- python39Packages.mathlibtools
- python39Packages.msal
- python39Packages.msal-extensions
- python39Packages.msrest
- python39Packages.msrestazure
- python39Packages.mwoauth
- python39Packages.oauthenticator
- python39Packages.oauthlib
- python39Packages.ondilo
- python39Packages.pyatmo
- python39Packages.pyflume
- python39Packages.pyfxa
- python39Packages.pyjwt
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.webexteamssdk
- sourcehut.dispatchsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122380` at 2ee56622 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- bareos
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.python-smarttub
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- ...

  8 packages failed to build:

- python38Packages.djangorestframework-jwt <https://gist.github.com/dbb071effb5ef822f955d9edab772f76>
- python38Packages.flask-appbuilder <https://gist.github.com/4e05c7369f7c69b6b121efe5b19bda70>
- python38Packages.globus-sdk <https://gist.github.com/b2bc4c7f317a954935c7d12b7331dc64>
- python38Packages.twilio <https://gist.github.com/f75c9535fa848c42f59451b0c25db4ad>
- python39Packages.djangorestframework-jwt <https://gist.github.com/35f2ec59072c26cd05fd299594517a5e>
- python39Packages.flask-appbuilder <https://gist.github.com/106127f3f810667e4ec62edb7c2d3270>
- python39Packages.globus-sdk <https://gist.github.com/eb1d9cef8631b2dbcd1f54b4fa1e8897>
- python39Packages.twilio <https://gist.github.com/e2740b207da92b19e260df785b7f98b6>

  346 packages skipped due to time constraints:

- apache-airflow
- appdaemon
- apprise (python38Packages.apprise)
- azure-cli
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- breezy (python38Packages.breezy)
- cabal2nix
- ...

  89 packages built successfully:

- alerta-server
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- cligh
- cloud-init
- eolie
- mathlibtools (python38Packages.mathlibtools)
- matrix-synapse
- pleroma-bot
- python38Packages.PyGithub
- python38Packages.adal
- python38Packages.atlassian-python-api
- python38Packages.azure-core
- python38Packages.azure-datalake-store
- python38Packages.azure-identity
- python38Packages.azure-storage-blob
- python38Packages.criticality-score
- python38Packages.discogs_client
- python38Packages.django-oauth-toolkit
- python38Packages.djangorestframework-simplejwt
- python38Packages.exchangelib
- python38Packages.flask-jwt-extended
- python38Packages.gidgethub
- python38Packages.google-auth-oauthlib
- python38Packages.homepluscontrol
- python38Packages.jupyterhub
- python38Packages.keep
- python38Packages.kubernetes
- python38Packages.lazr-restfulclient
- python38Packages.msal
- python38Packages.msal-extensions
- python38Packages.msrest
- python38Packages.msrestazure
- python38Packages.mwoauth
- python38Packages.oauthenticator
- python38Packages.oauthlib
- python38Packages.ondilo
- python38Packages.pyatmo
- python38Packages.pyflume
- python38Packages.pyfxa
- python38Packages.pyjwt
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.webexteamssdk
- python39Packages.PyGithub
- python39Packages.adal
- python39Packages.atlassian-python-api
- python39Packages.azure-core
- python39Packages.azure-datalake-store
- python39Packages.azure-identity
- python39Packages.azure-storage-blob
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.criticality-score
- python39Packages.discogs_client
- python39Packages.django-oauth-toolkit
- python39Packages.djangorestframework-simplejwt
- python39Packages.exchangelib
- python39Packages.flask-jwt-extended
- python39Packages.gidgethub
- python39Packages.google-auth-oauthlib
- python39Packages.homepluscontrol
- python39Packages.jupyterhub
- python39Packages.keep
- python39Packages.kubernetes
- python39Packages.lazr-restfulclient
- python39Packages.mathlibtools
- python39Packages.msal
- python39Packages.msal-extensions
- python39Packages.msrest
- python39Packages.msrestazure
- python39Packages.mwoauth
- python39Packages.oauthenticator
- python39Packages.oauthlib
- python39Packages.ondilo
- python39Packages.pyatmo
- python39Packages.pyflume
- python39Packages.pyfxa
- python39Packages.pyjwt
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.webexteamssdk
- sourcehut.dispatchsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
