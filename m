From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyjwt: 2.0.1 -> 2.1.0
Date: Thu, 06 May 2021 07:54:37 +0000
Message-ID: <121891.c833313610@nixpkgs.nixlore.dev>
In-Reply-To: <121891@nixpkgs.nixlore.dev>
References: <121891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121891#issuecomment-833313610
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121891` at f0cc3b12 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  22 packages failed to build:

- python38Packages.atlassian-python-api <https://gist.github.com/44343c4e703b01205e54dfd5d67c5fd5>
- python38Packages.djangorestframework-jwt <https://gist.github.com/40a3353e69c1b6c449d4f34f6aad0e90>
- python38Packages.exchangelib <https://gist.github.com/cdd609f760f18f38cb3207b9bf156f4d>
- python38Packages.flask-appbuilder <https://gist.github.com/7e3e42dd600498bde6dba610082c6865>
- python38Packages.globus-sdk <https://gist.github.com/c76d4f0debc774d5bd09731b62cdcee9>
- python38Packages.mwoauth <https://gist.github.com/00a4bdb7c4bf28d9583dc2e69a0503b4>
- python38Packages.oauthenticator <https://gist.github.com/e2b45eefa8ecbdc96faa1989ab4d98ab>
- python38Packages.pyflume <https://gist.github.com/35f8a4d3aa3dc14a2856cbdf978b2281>
- python38Packages.snowflake-connector-python <https://gist.github.com/a2cf807b440e3c1c2c9acb5528b38e12>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/f025aef292760b992e460377f1098a29>
- python38Packages.twilio <https://gist.github.com/e4f0078488ae8e911544c65f9aa25610>
- python39Packages.atlassian-python-api <https://gist.github.com/21d3fe5e80e1166918a0f437fd9bffd6>
- python39Packages.djangorestframework-jwt <https://gist.github.com/1a8c3a24dc9f3c7e66f27583d67b2bb0>
- python39Packages.exchangelib <https://gist.github.com/262aec0a24dc5590b3f08f65aa66c77a>
- python39Packages.flask-appbuilder <https://gist.github.com/ec87beefc169995971ab8d1a373452f6>
- python39Packages.globus-sdk <https://gist.github.com/c0d6e3fba6a8379608661bc8ebbb276d>
- python39Packages.mwoauth <https://gist.github.com/7372acf063fd1d0a469e8aaec854e852>
- python39Packages.oauthenticator <https://gist.github.com/cab1f45d687ffe5bec0c88c1645aa459>
- python39Packages.pyflume <https://gist.github.com/8420a5a98c075883d4e2873f1d4709e5>
- python39Packages.snowflake-connector-python <https://gist.github.com/721bf628fd5f0497b182a90d0d598255>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/088c05a9cefb75bd928d598d2ce7cb85>
- python39Packages.twilio <https://gist.github.com/0f624fe30fe1ae0ccd317de25e3d95a8>

  337 packages skipped due to time constraints:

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

  75 packages built successfully:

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
- python38Packages.azure-core
- python38Packages.azure-datalake-store
- python38Packages.azure-identity
- python38Packages.azure-storage-blob
- python38Packages.criticality-score
- python38Packages.discogs_client
- python38Packages.django-oauth-toolkit
- python38Packages.djangorestframework-simplejwt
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
- python38Packages.oauthlib
- python38Packages.ondilo
- python38Packages.pyatmo
- python38Packages.pyfxa
- python38Packages.pyjwt
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.webexteamssdk
- python39Packages.PyGithub
- python39Packages.adal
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
- python39Packages.oauthlib
- python39Packages.ondilo
- python39Packages.pyatmo
- python39Packages.pyfxa
- python39Packages.pyjwt
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.webexteamssdk
- sourcehut.dispatchsrht

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/msal/default.nix:29:0:
```
   |
29 |     description = "The Microsoft Authentication Library (MSAL) for Python library enables your app to access the Microsoft Cloud by supporting authentication of users with Microsoft Azure Active Directory accounts (AAD) and Microsoft Accounts (MSA) using industry standard OAuth2 and OpenID Connect";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121891` at 858098ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  23 packages failed to build:

- python38Packages.atlassian-python-api <https://gist.github.com/4493dc41ca12431628cb86529db27d1b>
- python38Packages.djangorestframework-jwt <https://gist.github.com/d64284835c6f05ab8b2c2ad6d4290854>
- python38Packages.exchangelib <https://gist.github.com/bf67dddb0cb1afc759e7e2515c75856c>
- python38Packages.flask-appbuilder <https://gist.github.com/e226a5a672d7f24291d666b2830cf3b6>
- python38Packages.globus-sdk <https://gist.github.com/904148f130da9064e480507f84b78024>
- python38Packages.mwoauth <https://gist.github.com/aea184edb627a736c892079d90cbd7dc>
- python38Packages.oauthenticator <https://gist.github.com/811c589cdcaf649f99e276b2953a906e>
- python38Packages.pyflume <https://gist.github.com/90cbf557d2445b4fe6b57172ba540b93>
- python38Packages.snowflake-connector-python <https://gist.github.com/1d394f81b830703b519fd0deb26eef72>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/9b36f2e9bca9d10dbb27deda2ff6c94e>
- python38Packages.twilio <https://gist.github.com/6a458be9aaf4866cfec07b7be415507b>
- python39Packages.atlassian-python-api <https://gist.github.com/275d1cc949d67e32176b008a6bef8499>
- python39Packages.djangorestframework-jwt <https://gist.github.com/03e1c1ec5c4cc1a82a737eb021da6410>
- python39Packages.exchangelib <https://gist.github.com/876151f9862404deb4c12ff6378254b8>
- python39Packages.flask-appbuilder <https://gist.github.com/0ec0f0df1bb456f2d3537cd2e2fb0ea5>
- python39Packages.globus-sdk <https://gist.github.com/7c79da55d7f8d3cd596a52678b089bb8>
- python39Packages.jupyterhub <https://gist.github.com/a1238285a2197cb988df1f96f069170d>
- python39Packages.mwoauth <https://gist.github.com/514931cc0e47113ca47185207d99a0ab>
- python39Packages.oauthenticator <https://gist.github.com/e7cf58659055ed650cd27a5dd196c447>
- python39Packages.pyflume <https://gist.github.com/a423369b685810528417d6d91948a29d>
- python39Packages.snowflake-connector-python <https://gist.github.com/18e2fd431191f4c818348ffabeb246dd>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/7369f7d69e0a6a3591d968553a12626f>
- python39Packages.twilio <https://gist.github.com/11d60cbc191c3e98151b6b8a7a1f5567>

  344 packages skipped due to time constraints:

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

  74 packages built successfully:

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
- python38Packages.azure-core
- python38Packages.azure-datalake-store
- python38Packages.azure-identity
- python38Packages.azure-storage-blob
- python38Packages.criticality-score
- python38Packages.discogs_client
- python38Packages.django-oauth-toolkit
- python38Packages.djangorestframework-simplejwt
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
- python38Packages.oauthlib
- python38Packages.ondilo
- python38Packages.pyatmo
- python38Packages.pyfxa
- python38Packages.pyjwt
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.webexteamssdk
- python39Packages.PyGithub
- python39Packages.adal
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
- python39Packages.flask-jwt-extended
- python39Packages.gidgethub
- python39Packages.google-auth-oauthlib
- python39Packages.homepluscontrol
- python39Packages.keep
- python39Packages.kubernetes
- python39Packages.lazr-restfulclient
- python39Packages.mathlibtools
- python39Packages.msal
- python39Packages.msal-extensions
- python39Packages.msrest
- python39Packages.msrestazure
- python39Packages.oauthlib
- python39Packages.ondilo
- python39Packages.pyatmo
- python39Packages.pyfxa
- python39Packages.pyjwt
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.webexteamssdk
- sourcehut.dispatchsrht

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
