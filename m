From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-debug-toolbar: 3.2.4 -> 3.4
Date: Fri, 06 May 2022 16:33:37 +0000
Message-ID: <171764.c1119796352@nixpkgs.nixlore.dev>
In-Reply-To: <171764@nixpkgs.nixlore.dev>
References: <171764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171764#issuecomment-1119796352
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/rkziazqqjc9hs6jg14w903c2f91g9fj9-python3.9-django-debug-toolbar-3.4.drv' failed with exit code 1;
       last 10 log lines:
       >     await asyncio.create_task(task())
       >   File "/build/source/tests/panels/test_sql.py", line 109, in task
       >     await sync_to_async(sql_call)()
       > AssertionError: SQLQueryTriggered not raised
       >
       > ----------------------------------------------------------------------
       > Ran 138 tests in 2.778s
       >
       > FAILED (failures=1, skipped=13)
       > Destroying test database for alias 'default'...
       For full logs, run 'nix log /nix/store/rkziazqqjc9hs6jg14w903c2f91g9fj9-python3.9-django-debug-toolbar-3.4.drv'.
```
