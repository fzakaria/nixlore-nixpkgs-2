From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.httpx: 0.19.0 -> 0.21.1
Date: Tue, 26 Oct 2021 15:05:14 +0000
Message-ID: <141974.c952033526@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974#issuecomment-952033526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 141974` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- python38Packages.envoy-reader: log was empty
- python38Packages.json-logging: log was empty
- python39Packages.cirq-rigetti: log was empty
- python39Packages.pyquil: log was empty

  16 packages failed to build and are new build failures:

- dyndnsc: log was empty
- python38Packages.cirq-rigetti: log was empty
- python38Packages.entrance: log was empty
- python38Packages.entrance-with-router-features: log was empty
- python38Packages.pyquil: log was empty
- python38Packages.sanic: log was empty
- python38Packages.sanic-auth: log was empty
- python38Packages.sanic-testing: log was empty
- python39Packages.entrance: log was empty
- python39Packages.entrance-with-router-features: log was empty
- python39Packages.envoy-reader: log was empty
- python39Packages.json-logging: log was empty
- python39Packages.sanic: log was empty
- python39Packages.sanic-auth: log was empty
- python39Packages.sanic-testing: log was empty
- wapiti: log was empty

77 packages built:

- apache-airflow (python39Packages.apache-airflow)
- datasette (python39Packages.datasette)
- faraday-cli
- gigalixir (python39Packages.gigalixir)
- lexicon
- python38Packages.PyRMVtransport
- python38Packages.amcrest
- python38Packages.apache-airflow
- python38Packages.asyncwhois
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.datasette
- python38Packages.datasette-template-sql
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.fastapi
- python38Packages.gigalixir
- python38Packages.ha-philipsjs
- python38Packages.httpx
- python38Packages.httpx-ntlm
- python38Packages.httpx-socks
- python38Packages.iotawattpy
- python38Packages.ipfshttpclient
- python38Packages.ismartgate
- python38Packages.pylitterbot
- python38Packages.pypoint
- python38Packages.pytest-httpx
- python38Packages.pytest-sanic
- python38Packages.qcs-api-client
- python38Packages.respx
- python38Packages.rollbar
- python38Packages.sanic-routing
- python38Packages.simple-rest-client
- python38Packages.slowapi
- python38Packages.sunpy
- python38Packages.teslajsonpy
- python38Packages.total-connect-client
- python38Packages.whodap
- python38Packages.youtube-search-python
- python38Packages.zeep
- python39Packages.PyRMVtransport
- python39Packages.amcrest
- python39Packages.asyncwhois
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.datasette-template-sql
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.fastapi
- python39Packages.ha-philipsjs
- python39Packages.httpx
- python39Packages.httpx-ntlm
- python39Packages.httpx-socks
- python39Packages.iotawattpy
- python39Packages.ipfshttpclient
- python39Packages.ismartgate
- python39Packages.pylitterbot
- python39Packages.pypoint
- python39Packages.pytest-httpx
- python39Packages.pytest-sanic
- python39Packages.qcs-api-client
- python39Packages.respx
- python39Packages.rollbar
- python39Packages.sanic-routing
- python39Packages.simple-rest-client
- python39Packages.slowapi
- python39Packages.sunpy
- python39Packages.teslajsonpy
- python39Packages.total-connect-client
- python39Packages.whodap
- python39Packages.youtube-search-python
- python39Packages.zeep
- soco-cli
- theharvester
- ytmdl
