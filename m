From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] home-assistant: 2021.5.5 -> 2021.6.3
Date: Thu, 03 Jun 2021 02:38:37 +0000
Message-ID: <125445.c853516716@nixpkgs.nixlore.dev>
In-Reply-To: <125445@nixpkgs.nixlore.dev>
References: <125445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125445#issuecomment-853516716
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125445` at dcdb6d2d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages failed to build:

- chia <https://gist.github.com/915c694b65c48bda0b68a5b45448c8f1>
- dyndnsc <https://gist.github.com/25f8c8deaf4bf82ea29315791c13f6d0>
- python38Packages.entrance <https://gist.github.com/88554e7c644e0ffc1bc82aca5624c397>
- python38Packages.entrance-with-router-features <https://gist.github.com/de8a5d0c943b2d5d4bf123b499cefd7f>
- python38Packages.hbmqtt <https://gist.github.com/7c5afb4294c190eb4702aa64da745d8a>
- python38Packages.json-logging <https://gist.github.com/0f7a70680e3f7c77ec1c19ad387a28a9>
- python38Packages.pytest-sanic <https://gist.github.com/f872dd70f0ddb41efc0c388de8d9ee83>
- python38Packages.python-smarttub <https://gist.github.com/e5127fbd76af851e6b2726eb397ae2e1>
- python38Packages.sanic <https://gist.github.com/c41e9edd8d65aa9c3957e0368e2f4b2d>
- python38Packages.sanic-auth <https://gist.github.com/09c945a97e94abbbee67c38bb7e6608a>
- python38Packages.sanic-testing <https://gist.github.com/420b9c62882664067dfdc1c6a061cd46>
- python39Packages.authcaptureproxy <https://gist.github.com/ddf3db56c8eabd5fe2f262d67f4ba1ea>
- python39Packages.entrance <https://gist.github.com/a00989a921a884c8a5626071f4ff2d94>
- python39Packages.entrance-with-router-features <https://gist.github.com/9313132eafd8ac058b9d895b4712a728>
- python39Packages.json-logging <https://gist.github.com/e2a4ddaf1a3ccfeed2fa8a65cbec8d8b>
- python39Packages.pytest-sanic <https://gist.github.com/df2e4b6c63c5eb6c44acc629fa4800b9>
- python39Packages.python-smarttub <https://gist.github.com/a98b26b26a90be360d64f7b666177b71>
- python39Packages.qiskit <https://gist.github.com/25f20558a3c2eaa8f49d9ac95b2d595b>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/72b15f3815539b859d50e95d5ff1c384>
- python39Packages.sanic <https://gist.github.com/2063fcf0d6170ae75b288baf172c87f1>
- python39Packages.sanic-auth <https://gist.github.com/d37cb5da4f1b69ae5b2eb901d2ac0172>
- python39Packages.sanic-testing <https://gist.github.com/1e2bd1127ed0f3cde9436b4683bb0676>

  7 packages skipped due to time constraints:

- home-assistant
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.slack-sdk
- python39Packages.slack-sdk
- python39Packages.teslajsonpy
- theharvester

  107 packages built successfully:

- appdaemon
- datasette (python38Packages.datasette)
- esphome
- grab-site
- onionshare
- onionshare-gui
- opsdroid
- platformio
- python38Packages.PyRMVtransport
- python38Packages.aioambient
- python38Packages.aiohomekit
- python38Packages.aiohue
- python38Packages.aiopvpc
- python38Packages.aiopylgtv
- python38Packages.amqtt
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.boschshcpy
- python38Packages.bravia-tv
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.envoy-reader
- python38Packages.fastapi
- python38Packages.flask-socketio
- python38Packages.garages-amsterdam
- python38Packages.gios
- python38Packages.growattserver
- python38Packages.ha-philipsjs
- python38Packages.hap-python
- python38Packages.homematicip
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ipfshttpclient
- python38Packages.ismartgate
- python38Packages.mattermostdriver
- python38Packages.nexia
- python38Packages.openhomedevice
- python38Packages.pyatmo
- python38Packages.pydroid-ipcam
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
- python38Packages.roonapi
- python38Packages.simplisafe-python
- python38Packages.systembridge
- python38Packages.teslajsonpy
- python38Packages.uvicorn
- python38Packages.venstarcolortouch
- python38Packages.websockets
- python38Packages.zwave-js-server-python
- python39Packages.PyRMVtransport
- python39Packages.aioambient
- python39Packages.aiohue
- python39Packages.aiopvpc
- python39Packages.aiopylgtv
- python39Packages.amqtt
- python39Packages.axis
- python39Packages.boschshcpy
- python39Packages.bravia-tv
- python39Packages.datasette
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.envoy-reader
- python39Packages.fastapi
- python39Packages.flask-socketio
- python39Packages.garages-amsterdam
- python39Packages.gios
- python39Packages.growattserver
- python39Packages.ha-philipsjs
- python39Packages.hap-python
- python39Packages.homematicip
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ipfshttpclient
- python39Packages.ismartgate
- python39Packages.mattermostdriver
- python39Packages.nexia
- python39Packages.openhomedevice
- python39Packages.pyatmo
- python39Packages.pydroid-ipcam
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
- python39Packages.roonapi
- python39Packages.simplisafe-python
- python39Packages.systembridge
- python39Packages.uvicorn
- python39Packages.venstarcolortouch
- python39Packages.websockets
- python39Packages.zwave-js-server-python
- urlwatch

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pydroid-ipcam/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/aiopvpc/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/websockets/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125445` at dcdb6d2d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages failed to build:

- chia <https://gist.github.com/8c91950ee869a63e266218f8dd3f2b2c>
- dyndnsc <https://gist.github.com/84c7a7ec8a507582a2e2df498107650a>
- home-assistant
- python38Packages.entrance <https://gist.github.com/3aba6ab2caff3ceedf2ebb2383f5d605>
- python38Packages.entrance-with-router-features <https://gist.github.com/aa1423f7924a2cf7d02078eb68506257>
- python38Packages.hbmqtt <https://gist.github.com/544cb5bf3eac7a8b34b057ba4d933a4b>
- python38Packages.json-logging <https://gist.github.com/0b6c9fe7ed823bbdc9c69e2399ff03fa>
- python38Packages.pytest-sanic <https://gist.github.com/90cc83b1ae89a7168c1b26bca6a913cc>
- python38Packages.python-smarttub <https://gist.github.com/579d53c67ed46c2d3ef9f83959253313>
- python38Packages.sanic <https://gist.github.com/73b33e65252b57d0626425e9385d668f>
- python38Packages.sanic-auth <https://gist.github.com/792c72dcd9416e07ddb4c86e21c30640>
- python38Packages.sanic-testing <https://gist.github.com/f0f63d4e011aebcda692ea41c7386245>
- python39Packages.entrance <https://gist.github.com/88b184a4f5d01611ec0ff54a4cd39d9c>
- python39Packages.entrance-with-router-features <https://gist.github.com/190378620fe3af42a0a14166f3e237b5>
- python39Packages.json-logging <https://gist.github.com/56399419c4e9aecd529fe868ff7ae2c7>
- python39Packages.pytest-sanic <https://gist.github.com/07aa0778fe1f289dc98c5d46784244dd>
- python39Packages.python-smarttub <https://gist.github.com/ee7b29cbd1f5c66c6d7008f19890a120>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/1564f32596b501ce288c1cf300228766>
- python39Packages.sanic <https://gist.github.com/078f3b69f2cd4ebc987744081c189a5a>
- python39Packages.sanic-auth <https://gist.github.com/59abbb2d18ffde0392c01829fda6f6b5>
- python39Packages.sanic-testing <https://gist.github.com/748769bda06225bd3beb94a629094c4f>

  7 packages skipped due to time constraints:

- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.slack-sdk
- python39Packages.qiskit
- python39Packages.slack-sdk
- python39Packages.teslajsonpy
- theharvester

  106 packages built successfully:

- appdaemon
- datasette (python38Packages.datasette)
- grab-site
- onionshare
- onionshare-gui
- opsdroid
- python38Packages.PyRMVtransport
- python38Packages.aioambient
- python38Packages.aiohomekit
- python38Packages.aiohue
- python38Packages.aiopvpc
- python38Packages.aiopylgtv
- python38Packages.amqtt
- python38Packages.authcaptureproxy
- python38Packages.axis
- python38Packages.boschshcpy
- python38Packages.bravia-tv
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.envoy-reader
- python38Packages.fastapi
- python38Packages.flask-socketio
- python38Packages.garages-amsterdam
- python38Packages.gios
- python38Packages.growattserver
- python38Packages.ha-philipsjs
- python38Packages.hap-python
- python38Packages.homematicip
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ipfshttpclient
- python38Packages.ismartgate
- python38Packages.mattermostdriver
- python38Packages.nexia
- python38Packages.openhomedevice
- python38Packages.pyatmo
- python38Packages.pydroid-ipcam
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
- python38Packages.roonapi
- python38Packages.simplisafe-python
- python38Packages.systembridge
- python38Packages.teslajsonpy
- python38Packages.uvicorn
- python38Packages.venstarcolortouch
- python38Packages.websockets
- python38Packages.zwave-js-server-python
- python39Packages.PyRMVtransport
- python39Packages.aioambient
- python39Packages.aiohue
- python39Packages.aiopvpc
- python39Packages.aiopylgtv
- python39Packages.amqtt
- python39Packages.authcaptureproxy
- python39Packages.axis
- python39Packages.boschshcpy
- python39Packages.bravia-tv
- python39Packages.datasette
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.envoy-reader
- python39Packages.fastapi
- python39Packages.flask-socketio
- python39Packages.garages-amsterdam
- python39Packages.gios
- python39Packages.growattserver
- python39Packages.ha-philipsjs
- python39Packages.hap-python
- python39Packages.homematicip
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ipfshttpclient
- python39Packages.ismartgate
- python39Packages.mattermostdriver
- python39Packages.nexia
- python39Packages.openhomedevice
- python39Packages.pyatmo
- python39Packages.pydroid-ipcam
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
- python39Packages.roonapi
- python39Packages.simplisafe-python
- python39Packages.systembridge
- python39Packages.uvicorn
- python39Packages.venstarcolortouch
- python39Packages.websockets
- python39Packages.zwave-js-server-python
- urlwatch

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/aiopvpc/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pydroid-ipcam/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/websockets/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
