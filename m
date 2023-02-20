From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zeroconf: 0.47.1 -> 0.47.3
Date: Mon, 20 Feb 2023 07:38:46 +0000
Message-ID: <217211.c1436485267@nixpkgs.nixlore.dev>
In-Reply-To: <217211@nixpkgs.nixlore.dev>
References: <217211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217211#issuecomment-1436485267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/g1yzlx8n7imp7z6rryigxwxpi9y4cvf3-homeassistant-test-abode-2023.2.5.drv' failed with exit code 1;
       last 10 log lines:
       > tests/components/abode/test_switch.py: 24 warnings
       > tests/components/abode/test_lock.py: 12 warnings
       >   /nix/store/hian5bm6xrb3k68z17krxgna9l5qziyb-python3.10-jaraco-abode-3.3.0/lib/python3.10/site-packages/jaraco/abode/devices/base.py:147: DeprecationWarning: Device.device_id is deprecated. Use .id.
       >     warnings.warn("Device.device_id is deprecated. Use .id.", DeprecationWarning)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/components/abode/test_config_flow.py::test_step_mfa - AssertionError: assert (False or False)
       > ============ 51 passed, 440 warnings, 1 error in 146.24s (0:02:26) =============
       > /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/g1yzlx8n7imp7z6rryigxwxpi9y4cvf3-homeassistant-test-abode-2023.2.5.drv'.
error: builder for '/nix/store/zy9rqkx5s0zynanwaz78a34pfnlarh97-homeassistant-test-websocket_api-2023.2.5.drv' failed with exit code 1;
       last 10 log lines:
       > 2023-02-19 21:13:32.006 INFO     MainThread homeassistant.setup:setup.py:225 Setting up websocket_api
       > 2023-02-19 21:13:32.006 INFO     MainThread homeassistant.setup:setup.py:275 Setup of domain websocket_api took 0.0 seconds
       > --------------------------- Captured stderr teardown ---------------------------
       > INFO:aiohttp.access:127.0.0.1 [19/Feb/2023:21:13:32 +0000] "GET /api/websocket HTTP/1.1" 101 0 "-" "Python/3.10 aiohttp/3.8.1"
       > ---------------------------- Captured log teardown -----------------------------
       > 2023-02-19 21:13:35.099 INFO     MainThread aiohttp.access:web_log.py:206 127.0.0.1 [19/Feb/2023:21:13:32 +0000] "GET /api/websocket HTTP/1.1" 101 0 "-" "Python/3.10 aiohttp/3.8.1"
       > =========================== short test summary info ============================
       > FAILED tests/components/websocket_api/test_commands.py::test_subscribe_unsubscribe_events - AssertionError: assert 10 == (10 + 1)
       > ======================== 1 failed, 91 passed in 13.98s =========================
```
