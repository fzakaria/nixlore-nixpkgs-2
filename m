From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.arabic-reshaper: 2.1.3 -> 2.1.4
Date: Wed, 05 Oct 2022 21:20:20 +0000
Message-ID: <192543.c1268989294@nixpkgs.nixlore.dev>
In-Reply-To: <192543@nixpkgs.nixlore.dev>
References: <192543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192543#issuecomment-1268989294
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192543` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- maigret

  5 packages built:

- python310Packages.arabic-reshaper
- python310Packages.xhtml2pdf
- python39Packages.arabic-reshaper
- python39Packages.xhtml2pdf
- sasview
```
error: builder for '/nix/store/pgb8j8g0ywck13w9w0v440pb38kd8mip-maigret-0.4.3.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_executors.py:37: AssertionError
       > ------------------------------ Captured log setup ------------------------------
       > ERROR    root:conftest.py:37 Removed test reports []
       > ----------------------------- Captured stderr call -----------------------------
       > 100%|██████████| 10/10 [00:00<00:00, 49.65it/s]
       > ---------------------------- Captured log teardown -----------------------------
       > ERROR    root:conftest.py:37 Removed test reports []
       > =========================== short test summary info ============================
       > FAILED tests/test_executors.py::test_asyncio_progressbar_executor - assert 0....
       > ============ 1 failed, 58 passed, 1 skipped, 6 deselected in 33.66s ============
       For full logs, run 'nix log /nix/store/pgb8j8g0ywck13w9w0v440pb38kd8mip-maigret-0.4.3.drv'.
```
