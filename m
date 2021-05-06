From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcstatus: 5.1.4 -> 5.2.0
Date: Thu, 06 May 2021 21:32:02 +0000
Message-ID: <121955.c833882006@nixpkgs.nixlore.dev>
In-Reply-To: <121955@nixpkgs.nixlore.dev>
References: <121955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121955#issuecomment-833882006
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Failure seems unrelated at first glance.

```bash
building '/nix/store/mzwjw9chvndn1rgw1hka6hl5970cqsa7-homeassistant-2021.5.0.drv'...
builder for '/nix/store/mzwjw9chvndn1rgw1hka6hl5970cqsa7-homeassistant-2021.5.0.drv' failed with exit code 1; last 10 log lines:
      gc.collect()
  
  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/components/mobile_app/test_webhook.py::test_webhook_handle_get_config[pyloop]
  = 1 failed, 8656 passed, 5 skipped, 466 warnings, 1 rerun in 1242.97s (0:20:42) =
``
