From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ondilo: 0.2.0 -> 0.3.0
Date: Thu, 06 May 2021 22:30:57 +0000
Message-ID: <121957.c833915878@nixpkgs.nixlore.dev>
In-Reply-To: <121957@nixpkgs.nixlore.dev>
References: <121957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121957#issuecomment-833915878
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failure as in two other runs.

```bash
builder for '/nix/store/gyq16skp79m9q2v9jlzj0bc3aakjp3xi-homeassistant-2021.5.0.drv' failed with exit code 1; last 10 log lines:
      acc.async_stop()
  
  tests/components/hyperion/test_config_flow.py::test_auth_create_token_approval_declined_task_canceled[pyloop]
    /nix/store/2iw49sz25hwnxvhdhzljrgnacyhjzn1j-python3.8-aiohttp-3.7.4.post0/lib/python3.8/site-packages/aiohttp/test_utils.py:536: RuntimeWarning: coroutine 'ServiceRegistry.async_call' was never awaited
      gc.collect()
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/components/mobile_app/test_webhook.py::test_webhook_handle_get_config[pyloop]
```
