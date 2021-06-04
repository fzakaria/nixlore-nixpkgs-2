From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] home-assistant: 2021.5.5 -> 2021.6.3
Date: Fri, 04 Jun 2021 02:58:19 +0000
Message-ID: <125445.c854321391@nixpkgs.nixlore.dev>
In-Reply-To: <125445@nixpkgs.nixlore.dev>
References: <125445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125445#issuecomment-854321391
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All broken builds are related to websocket pins, except for theharvester, which gets stuck in python3Packages.aiomultiprocess.

  2 packages marked as broken and skipped:

- python38Packages.python-smarttub
- python39Packages.python-smarttub

  19 packages failed to build:

- chia
- dyndnsc
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.hbmqtt
- python38Packages.json-logging
- python38Packages.pytest-sanic
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.json-logging
- python39Packages.pytest-sanic
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- theharvester

  113 packages built:

- appdaemon
- datasette (python38Packages.datasette)
- esphome
- grab-site
- home-assistant
- onionshare
- onionshare-gui
- opsdroid
- platformio
- python38Packages.HAP-python (python38Packages.hap-python)
- python38Packages.PyRMVtransport
- python38Packages.aioambient
- python38Packages.aiohomekit
- python38Packages.aiohue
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
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.respx
- python38Packages.roombapy
- python38Packages.roonapi
- python38Packages.simplisafe-python
- python38Packages.slack-sdk
- python38Packages.systembridge
- python38Packages.teslajsonpy
- python38Packages.uvicorn
- python38Packages.venstarcolortouch
- python38Packages.websockets
- python38Packages.zwave-js-server-python
- python39Packages.HAP-python (python39Packages.hap-python)
- python39Packages.PyRMVtransport
- python39Packages.aioambient
- python39Packages.aiohue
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
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
- python39Packages.respx
- python39Packages.roombapy
- python39Packages.roonapi
- python39Packages.simplisafe-python
- python39Packages.slack-sdk
- python39Packages.systembridge
- python39Packages.teslajsonpy
- python39Packages.uvicorn
- python39Packages.venstarcolortouch
- python39Packages.websockets
- python39Packages.zwave-js-server-python
- urlwatch
