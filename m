From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpcore: 0.13.4 -> 0.13.6
Date: Wed, 16 Jun 2021 11:02:22 +0000
Message-ID: <127054.c862284775@nixpkgs.nixlore.dev>
In-Reply-To: <127054@nixpkgs.nixlore.dev>
References: <127054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127054#issuecomment-862284775
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failed builds were just flaky, couldn't reproduce again.

  5 packages failed to build:

- python38Packages.authcaptureproxy
- python38Packages.teslajsonpy
- python39Packages.authcaptureproxy
- python39Packages.json-logging
- python39Packages.teslajsonpy

  52 packages built:

- datasette (python38Packages.datasette)
- dyndnsc
- home-assistant
- lexicon
- python38Packages.PyRMVtransport
- python38Packages.axis
- python38Packages.denonavr
- python38Packages.dependency-injector
- python38Packages.elmax
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.envoy-reader
- python38Packages.fastapi
- python38Packages.ha-philipsjs
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ipfshttpclient
- python38Packages.ismartgate
- python38Packages.json-logging
- python38Packages.pylitterbot
- python38Packages.pytest-httpx
- python38Packages.pytest-sanic
- python38Packages.respx
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.sunpy
- python38Packages.zeep
- python39Packages.PyRMVtransport
- python39Packages.axis
- python39Packages.datasette
- python39Packages.denonavr
- python39Packages.dependency-injector
- python39Packages.elmax
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.envoy-reader
- python39Packages.fastapi
- python39Packages.ha-philipsjs
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ipfshttpclient
- python39Packages.ismartgate
- python39Packages.pylitterbot
- python39Packages.pytest-httpx
- python39Packages.pytest-sanic
- python39Packages.respx
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.sunpy
- python39Packages.zeep
```
error: build of '/nix/store/56sgg3703l0f5ynzdz2sl31jfn293mj2-python3.9-json-logging-1.3.0.drv' on 'ssh://hexa@phoibe.cysec.de' failed: builder for '/nix/store/56sgg3703l0f5ynzdz2sl31jfn293mj2-python3.9-json-logging-1.3.0.drv' failed with exit code 1
builder for '/nix/store/56sgg3703l0f5ynzdz2sl31jfn293mj2-python3.9-json-logging-1.3.0.drv' failed with exit code 1; last 10 log lines:
  >           raise ConnectionError(e, request=request)
  E           requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', port=5000): Max retries exceeded with url: / (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7ffff50a6fd0>: Failed to establish a new connection: [Errno 111] Connection refused'))
  
  /nix/store/3v89ph0cc4a66xh8lm8kwxv1mcqf9g5q-python3.9-requests-2.25.1/lib/python3.9/site-packages/requests/adapters.py:516: ConnectionError
  =========================== short test summary info ============================
  FAILED tests/smoketests/test_run_smoketest.py::test_api_example[fastapi] - re...
  FAILED tests/smoketests/test_run_smoketest.py::test_api_example[flask] - requ...
  FAILED tests/smoketests/test_run_smoketest.py::test_api_example[sanic] - requ...
  ================= 3 failed, 20 passed, 1 deselected in 15.93s ==================
```
```
error: build of '/nix/store/7h2vg0x0jx44k26bnsg9wzqjr7a7d1h2-python3.9-authcaptureproxy-1.0.1.drv' on 'ssh://hexa@phoibe.cysec.de' failed: builder for '/nix/store/7h2vg0x0jx44k26bnsg9wzqjr7a7d1h2-python3.9-authcaptureproxy-1.0.1.drv' failed with exit code 1
builder for '/nix/store/7h2vg0x0jx44k26bnsg9wzqjr7a7d1h2-python3.9-authcaptureproxy-1.0.1.drv' failed with exit code 1; last 10 log lines:
  >           assert soup.find("body").contents[0] == text
  E           assert <div id="countdown"></div> == ''
  E             +<div id="countdown"></div>
  E             -''
  
  tests/test_stackoverflow.py:51: AssertionError
  =========================== short test summary info ============================
  FAILED tests/test_stackoverflow.py::test_return_timer_countdown_refresh_html
  ========================= 1 failed, 18 passed in 3.33s =========================
  builder for '/nix/store/7h2vg0x0jx44k26bnsg9wzqjr7a7d1h2-python3.9-authcaptureproxy-1.0.1.drv' failed with exit code 1
```
