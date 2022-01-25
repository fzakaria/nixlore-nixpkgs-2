From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.6.0 -> 3.0.1
Date: Tue, 25 Jan 2022 03:27:16 +0000
Message-ID: <156466.c1020774872@nixpkgs.nixlore.dev>
In-Reply-To: <156466@nixpkgs.nixlore.dev>
References: <156466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156466#issuecomment-1020774872
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT:** see update below

Posting logs from the failures:

```
error: builder for '/nix/store/sgg1s2xr356i78r344qcqk4namwqcqvj-httpie-3.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > =============================== warnings summary ===============================
       > tests/test_encoding.py: 12 warnings
       > tests/test_stream.py: 8 warnings
       >   /nix/store/zvn7pcxxhxpyd3394qjc5l7l2di9gprx-python3.9-responses-0.16.0/lib/python3.9/site-packages/responses/__init__.py:396: DeprecationWarning: stream argument is deprecated. Use stream parameter in request directly
       >     warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_plugins_cli.py::test_plugins_upgrade - AssertionError: asse...
       > = 1 failed, 865 passed, 4 skipped, 9 deselected, 1 xfailed, 20 warnings in 64.05s (0:01:04) =
       For full logs, run 'nix log /nix/store/sgg1s2xr356i78r344qcqk4namwqcqvj-httpie-3.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/6ydl6shcxdh83l3cyhdiv1f2x52ib59b-http-prompt-1.0.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/nyn5mxlz91pzvfr8h9j9sinpgq82sw5b-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/156466

2 packages failed to build:
http-prompt httpie

error: build log of '/nix/store/6ydl6shcxdh83l3cyhdiv1f2x52ib59b-http-prompt-1.0.0.drv' is not available
error: build log of '/nix/store/ihb3bf0rsnk737q2c38xnjxw2za48mgw-http-prompt-1.0.0' is not available
```
