From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simplisafe-python: 9.6.10 -> 10.0.0
Date: Sat, 29 May 2021 00:34:02 +0000
Message-ID: <121990.c850736248@nixpkgs.nixlore.dev>
In-Reply-To: <121990@nixpkgs.nixlore.dev>
References: <121990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121990#issuecomment-850736248
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`home-assistant` fails to build with:

```
  Traceback (most recent call last):
    File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/asyncio/queues.py", line 165, in get
      getter.cancel()  # Just in case getter is not done yet.
    File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/asyncio/base_events.py", line 719, in call_soon
      self._check_closed()
    File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/asyncio/base_events.py", line 508, in _check_closed
      raise RuntimeError('Event loop is closed')
  RuntimeError: Event loop is closed
  
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
ERROR tests/components/simplisafe/test_config_flow.py
= 11709 passed, 8 skipped, 2 xfailed, 616 warnings, 1 error in 1997.86s (0:33:17) =
```

nixos x86_64
