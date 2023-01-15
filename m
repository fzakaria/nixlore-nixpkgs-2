From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pscript: 0.7.6 -> 0.7.7
Date: Sun, 15 Jan 2023 09:26:13 +0000
Message-ID: <210850.c1383100681@nixpkgs.nixlore.dev>
In-Reply-To: <210850@nixpkgs.nixlore.dev>
References: <210850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210850#issuecomment-1383100681
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210850` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python310Packages.timetagger
- python311Packages.timetagger
- timetagger

  2 packages built:

- python310Packages.pscript
- python311Packages.pscript
```bash
error: builder for '/nix/store/myqikb6hxlc2cj8g3q519fgmgsmyzb7k-python3.11-timetagger-22.12.1.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_server_apiserver.py::test_apitoken
       > tests/test_server_assetserver.py::test_assets
       >   /nix/store/gc90hdir6alg388b631ab9ry7sh3q1bh-python3.11-asgineer-0.8.1/lib/python3.11/site-packages/asgineer/testutils.py:53: DeprecationWarning: There is no current event loop
       >     self._loop = asyncio.get_event_loop() if loop is None else loop
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_client_dt.py::test_duration_string - RuntimeError: [Errno 2] No such file or directory: 'node'
       > ================== 1 failed, 29 passed, 20 warnings in 8.14s ===================
[...]
```
