From: "rumpelsepp" <rumpelsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gallia: 1.1.4 -> 1.3.0
Date: Wed, 27 Sep 2023 10:45:58 +0000
Message-ID: <257633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257633
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why the tests fail, is this a bug in `nixpkgs` or is something else broken? Tests upstream are just fine.

```
error: builder for '/nix/store/j4091gl6lpcvfvgkjw2mrf3h7mj4r5jm-gallia-1.3.0.drv' failed with exit code 2;
       last 10 log lines:
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR src/gallia/commands/primitive/uds/test_xcp.py
       > ERROR tests/test_config.py
       > ERROR tests/test_helpers.py
       > ERROR tests/test_target_uris.py
       > ERROR tests/test_transports.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ========================= 1 warning, 5 errors in 0.38s =========================
       > /nix/store/vr6wwdxkmyy44sg0gwxi10b8fc5zhwz0-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/j4091gl6lpcvfvgkjw2mrf3h7mj4r5jm-gallia-1.3.0.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257633
base-commit: 4a359e2106bc1eb23d9c99837e8f1ecb90453f3e
