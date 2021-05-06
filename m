From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyjwt: 2.0.1 -> 2.1.0
Date: Thu, 06 May 2021 16:40:16 +0000
Message-ID: <121891.r653670737@nixpkgs.nixlore.dev>
In-Reply-To: <121891@nixpkgs.nixlore.dev>
References: <121891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121891#pullrequestreview-653670737
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lots of fixes here. LGTM.

----------------

Result of `nixpkgs-review pr 121891` at 2162e06a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  11 packages failed to build:

- python38Packages.atlassian-python-api
- python38Packages.djangorestframework-jwt
- python38Packages.exchangelib
- python38Packages.flask-appbuilder
- python38Packages.globus-sdk
- python38Packages.twilio
- python39Packages.atlassian-python-api
- python39Packages.djangorestframework-jwt
- python39Packages.flask-appbuilder
- python39Packages.globus-sdk
- python39Packages.twilio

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

  86 packages built successfully:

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

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/snowflake-connector-python/default.nix:13:3:
```
   |
13 | , isPy3k
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:73:3:
```
   |
73 |   meta = with lib; {
   |   ^
```

Reviewed-by: rmcgibbo <rmcgibbo@users.noreply.github.com>
