From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyio: 3.3.2 -> 3.3.4
Date: Mon, 22 Nov 2021 14:45:35 +0000
Message-ID: <146367.c975601343@nixpkgs.nixlore.dev>
In-Reply-To: <146367@nixpkgs.nixlore.dev>
References: <146367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146367#issuecomment-975601343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 146367` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python38Packages.hug
- python38Packages.pytest-sanic
- python39Packages.hug
- python39Packages.pytest-sanic

  4 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- python38Packages.httpx-socks: log was empty
- python39Packages.httpx-socks: log was empty
- wapiti: log was empty

  35 packages failed to build and are new build failures:

- esphome: log was empty
- platformio: log was empty
- python38Packages.asyncclick: log was empty
- python38Packages.authcaptureproxy: log was empty
- python38Packages.cirq: log was empty
- python38Packages.cirq-rigetti: log was empty
- python38Packages.dependency-injector: log was empty
- python38Packages.envoy-reader: log was empty
- python38Packages.fastapi: log was empty
- python38Packages.ha-philipsjs: log was empty
- python38Packages.ismartgate: log was empty
- python38Packages.json-logging: log was empty
- python38Packages.jupyter-server-mathjax: log was empty
- python38Packages.jupyter_server: log was empty
- python38Packages.jupyterlab: log was empty
- python38Packages.jupyterlab-git: log was empty
- python38Packages.jupyterlab_server: log was empty
- python38Packages.jupytext: log was empty
- python38Packages.nbclassic: log was empty
- python38Packages.nbdime: log was empty
- python38Packages.pyquil: log was empty
- python38Packages.python-kasa: log was empty
- python38Packages.respx: log was empty
- python38Packages.slowapi: log was empty
- python38Packages.starlette: log was empty
- python38Packages.teslajsonpy: log was empty
- python39Packages.cirq: log was empty
- python39Packages.jupyter-server-mathjax: log was empty
- python39Packages.jupyter_server: log was empty
- python39Packages.jupyterlab: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.jupyterlab_server: log was empty
- python39Packages.jupytext: log was empty
- python39Packages.nbclassic: log was empty
- python39Packages.nbdime: log was empty

98 packages built:

- apache-airflow (python39Packages.apache-airflow)
- datasette (python39Packages.datasette)
- dyndnsc
- faraday-cli
- gigalixir (python39Packages.gigalixir)
- lexicon
- mailman
- odoo
- pylode
- python38Packages.amcrest
- python38Packages.anyio
- python38Packages.apache-airflow
- python38Packages.asyncwhois
- python38Packages.axis
- python38Packages.datasette
- python38Packages.datasette-template-sql
- python38Packages.denonavr
- python38Packages.elmax
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.falcon
- python38Packages.gigalixir
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.httpx-ntlm
- python38Packages.iotawattpy
- python38Packages.ipfshttpclient
- python38Packages.ircrobots
- python38Packages.mailman (python39Packages.mailman)
- python38Packages.openapi-core
- python38Packages.pylitterbot
- python38Packages.pypoint
- python38Packages.pyrmvtransport
- python38Packages.pytest-httpx
- python38Packages.qcs-api-client
- python38Packages.rollbar
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.simple-rest-client
- python38Packages.sunpy
- python38Packages.total-connect-client
- python38Packages.webargs
- python38Packages.whodap
- python38Packages.youtube-search-python
- python38Packages.zeep
- python39Packages.amcrest
- python39Packages.anyio
- python39Packages.asyncclick
- python39Packages.asyncwhois
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.cirq-rigetti
- python39Packages.datasette-template-sql
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.envoy-reader
- python39Packages.falcon
- python39Packages.fastapi
- python39Packages.ha-philipsjs
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.httpx-ntlm
- python39Packages.iotawattpy
- python39Packages.ipfshttpclient
- python39Packages.ircrobots
- python39Packages.ismartgate
- python39Packages.json-logging
- python39Packages.mailman-hyperkitty
- python39Packages.openapi-core
- python39Packages.pylitterbot
- python39Packages.pypoint
- python39Packages.pyquil
- python39Packages.pyrmvtransport
- python39Packages.pytest-httpx
- python39Packages.python-kasa
- python39Packages.qcs-api-client
- python39Packages.respx
- python39Packages.rollbar
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.simple-rest-client
- python39Packages.slowapi
- python39Packages.starlette
- python39Packages.sunpy
- python39Packages.teslajsonpy
- python39Packages.total-connect-client
- python39Packages.webargs
- python39Packages.whodap
- python39Packages.youtube-search-python
- python39Packages.zeep
- soco-cli
- theharvester
- ytmdl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

odoo:

error: build log of '/nix/store/319jzwp6jdcnb5ydvbfw9zjky3mm8dll-odoo-15.0.20211029' is not available
When evaluating attribute ‘odoo’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/applications/finance/odoo/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
warning: unused-argument
Unused argument: `python3`.
Near pkgs/applications/finance/odoo/default.nix:4:3:
```
  |
4 | , python3
  |   ^
```
python38Packages.entrance:

error: build log of '/nix/store/irpz9zppfpc9q95q2qffvxlrwh53pv8p-python3.8-entrance-1.1.17' is not available
When evaluating attribute ‘python38Packages.entrance’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.entrance-with-router-features:

error: build log of '/nix/store/4chkjaj4y40nr1j3iwzd24y9r38d071n-python3.8-entrance-1.1.17' is not available
When evaluating attribute ‘python38Packages.entrance-with-router-features’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.respx:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-httpx-0.19.0

Near pkgs/development/python-modules/respx/default.nix:28:3:
```
   |
28 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/respx/default.nix:24:3:
```
   |
24 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.rollbar:

error: build log of '/nix/store/pqpj7xwhakj34abq38220w7pcmd61chw-python3.8-rollbar-0.16.2' is not available
When evaluating attribute ‘python38Packages.rollbar’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/rollbar/default.nix:45:5:
```
   |
45 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.entrance:

error: build log of '/nix/store/c7ip39qscqbs5sy6i2zc0g1nbmq34ink-python3.9-entrance-1.1.17' is not available
When evaluating attribute ‘python39Packages.entrance’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.entrance-with-router-features:

error: build log of '/nix/store/595wj8w7bzfb01fgx95zhy78igqp5c5v-python3.9-entrance-1.1.17' is not available
When evaluating attribute ‘python39Packages.entrance-with-router-features’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/entrance/default.nix:39:
```
   |
39 |     description = "A server framework for web apps with an Elm frontend";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.respx:

error: build log of '/nix/store/hlyjrkk5nwm4zwmh7wjib9j3gwjz3pba-python3.9-respx-0.17.1' is not available
When evaluating attribute ‘python39Packages.respx’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-httpx-0.19.0

Near pkgs/development/python-modules/respx/default.nix:28:3:
```
   |
28 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/respx/default.nix:24:3:
```
   |
24 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.rollbar:

error: build log of '/nix/store/4alx2za32bj69qrabfhcwincszxk0vrx-python3.9-rollbar-0.16.2' is not available
When evaluating attribute ‘python39Packages.rollbar’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/rollbar/default.nix:45:5:
```
   |
45 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
