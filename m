From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hdate: init 0.10.2
Date: Thu, 06 May 2021 22:26:21 +0000
Message-ID: <120250.c833913437@nixpkgs.nixlore.dev>
In-Reply-To: <120250@nixpkgs.nixlore.dev>
References: <120250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120250#issuecomment-833913437
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_webhook_handle_get_config` is failing as in #121955

```bash
builder for '/nix/store/2gs18qwvw75kq2x8x9dalxrphy9v3m1n-homeassistant-2021.5.0.drv' failed with exit code 1; last 10 log lines:
      gc.collect()
  
  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/components/mobile_app/test_webhook.py::test_webhook_handle_get_config[pyloop]
  = 1 failed, 8735 passed, 5 skipped, 466 warnings, 1 rerun in 1235.82s (0:20:35) =
```
