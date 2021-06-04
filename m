From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.websockets: add patch for CVE-2021-33880
Date: Fri, 04 Jun 2021 02:19:06 +0000
Message-ID: <125567.c854307202@nixpkgs.nixlore.dev>
In-Reply-To: <125567@nixpkgs.nixlore.dev>
References: <125567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125567#issuecomment-854307202
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125567` at 968e9531 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python38Packages.pytest-sanic <https://gist.github.com/b3a36c51d3929feea56d500bc36a27dc>
- python39Packages.authcaptureproxy <https://gist.github.com/f12f25189397bbc2dce44f8032403aa4>
- python39Packages.pytest-sanic <https://gist.github.com/ba61d46a444f75f28138bd219a4e18a3>
- python39Packages.qiskit <https://gist.github.com/1ae73d1011330077eeec96cef7dcc92c>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/98715ce4d063066ae740d1359753d71c>

  6 packages skipped due to time constraints:

- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.slack-sdk
- python39Packages.slack-sdk
- python39Packages.teslajsonpy
- theharvester

  84 packages built successfully:

- appdaemon
- chia
- datasette (python38Packages.datasette)
- dyndnsc
- grab-site
- home-assistant
- onionshare
- onionshare-gui
- opsdroid
- python38Packages.PyRMVtransport
- python38Packages.aioambient
- python38Packages.aiopylgtv
- python38Packages.amqtt
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.flask-socketio
- python38Packages.ha-philipsjs
- python38Packages.hbmqtt
- python38Packages.homematicip
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ipfshttpclient
- python38Packages.json-logging
- python38Packages.mattermostdriver
- python38Packages.pylitterbot
- python38Packages.pyppeteer
- python38Packages.pytest-httpx
- python38Packages.python-binance
- python38Packages.python-engineio
- python38Packages.python-engineio_3
- python38Packages.python-socketio
- python38Packages.python-socketio_4
- python38Packages.respx
- python38Packages.roombapy
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.simplisafe-python
- python38Packages.teslajsonpy
- python38Packages.uvicorn
- python38Packages.websockets
- python39Packages.PyRMVtransport
- python39Packages.aioambient
- python39Packages.aiopylgtv
- python39Packages.amqtt
- python39Packages.axis
- python39Packages.datasette
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.fastapi
- python39Packages.flask-socketio
- python39Packages.ha-philipsjs
- python39Packages.homematicip
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ipfshttpclient
- python39Packages.json-logging
- python39Packages.mattermostdriver
- python39Packages.pylitterbot
- python39Packages.pyppeteer
- python39Packages.pytest-httpx
- python39Packages.python-binance
- python39Packages.python-engineio
- python39Packages.python-engineio_3
- python39Packages.python-socketio
- python39Packages.python-socketio_4
- python39Packages.respx
- python39Packages.roombapy
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.simplisafe-python
- python39Packages.uvicorn
- python39Packages.websockets
- urlwatch

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/websockets/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/websockets/default.nix:6:3:
```
  |
6 | , pytest
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/websockets/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
