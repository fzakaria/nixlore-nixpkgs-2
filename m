From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.sanic*: bump
Date: Fri, 14 Jan 2022 01:04:11 +0000
Message-ID: <154958.c1012656213@nixpkgs.nixlore.dev>
In-Reply-To: <154958@nixpkgs.nixlore.dev>
References: <154958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154958#issuecomment-1012656213
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` complains but could be flaky.

```bash
error: builder for '/nix/store/a9wvr51ry33hvzwr05l1nlvlxhzf1nk4-python3.9-sanic-21.12.1.drv' failed with exit code 1;
       last 10 log lines:
       >   OPS: Operations Per Second, computed as 1 / Mean
       > =========================== short test summary info ============================
       > FAILED tests/test_cli.py::test_noisy_exceptions[--noisy-exceptions-True] - Ty...
       >
       > Results (194.10s):
       >     1014 passed
       >        1 failed
       >          - tests/test_cli.py:246 test_noisy_exceptions[--noisy-exceptions-True]
       >        6 skipped
       >       93 deselected
       For full logs, run 'nix log /nix/store/a9wvr51ry33hvzwr05l1nlvlxhzf1nk4-python3.9-sanic-21.12.1.drv'.
```
