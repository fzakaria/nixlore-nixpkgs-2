From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xknx: 0.18.5 -> 0.18.7
Date: Sat, 12 Jun 2021 18:42:55 +0000
Message-ID: <126666.c860093092@nixpkgs.nixlore.dev>
In-Reply-To: <126666@nixpkgs.nixlore.dev>
References: <126666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126666#issuecomment-860093092
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/pfkzxsvwz7qk2bvszvjm6chxgpm6y014-homeassistant-2021.6.3.drv' failed with exit code 1; last 10 log lines:
  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(

  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/components/hue/test_sensor_base.py::test_hue_events[pyloop] - as...
  = 1 failed, 12062 passed, 8 skipped, 2 xfailed, 1927 warnings, 1 rerun in 2122.96s (0:35:22) =
  DEBUG:pysonos.data_structures_entry:pysonos.data_structures_entry imported
  DEBUG:pyvera:DEBUG logging is ON
```
