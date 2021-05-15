From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.5.3 -> 2021.5.4
Date: Sat, 15 May 2021 08:25:55 +0000
Message-ID: <123056.c841622059@nixpkgs.nixlore.dev>
In-Reply-To: <123056@nixpkgs.nixlore.dev>
References: <123056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123056#issuecomment-841622059
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to have been a failure on aarch64
```
 >
       > tests/components/hyperion/test_config_flow.py::test_auth_create_token_approval_declined_task_canceled[pyloop]
       >   /nix/store/l8hhssp3l42h05nxh7f8avd05jxs8lwm-python3.8-aiohttp-3.7.4.post0/lib/python3.8/site-packages/aiohttp/test_utils.py:536: RuntimeWarning: coroutine 'ServiceRegistry.async_call' was never awaited
       >     gc.collect()
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/components/prometheus/test_init.py::test_view[pyloop] - assert '...
       > ===== 1 failed, 8959 passed, 5 skipped, 7005 warnings in 798.98s (0:13:18) =====
       For full logs, run 'nix log /nix/store/ip9law6xvsbb34vrmm4326a86ddffvpq-homeassistant-2021.5.4.drv'.
```

Can somebody confirm it's a transient failure?
