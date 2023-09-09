From: "moonshxne" <moonshxne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Sat, 09 Sep 2023 13:47:02 +0000
Message-ID: <253971.c1712515996@nixpkgs.nixlore.dev>
In-Reply-To: <253971@nixpkgs.nixlore.dev>
References: <253971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253971#issuecomment-1712515996
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
error: builder for '/nix/store/0l35ir5wsvaxlx533v6ymi8xs9fnisp8-python3.10-poetry-core-1.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vendors/pyproject.toml
       > patching sources
       > applying patch /nix/store/b4w2fblzs0xfpmr6wp4abka4cmnipr51-0bdf29e9631fda9436066a07ca8e69a4aa97a31e.patch
       > patching file Makefile
       > patching file src/poetry/core/_vendor/pkgutil_resolve_name.LICENSE
       > patching file src/poetry/core/_vendor/pkgutil_resolve_name.py
       > patching file src/poetry/core/_vendor/vendor.txt
       > Hunk #1 FAILED at 2.
       > 1 out of 1 hunk FAILED -- saving rejects to file src/poetry/core/_vendor/vendor.txt.rej
       For full logs, run 'nix-store -l /nix/store/0l35ir5wsvaxlx533v6ymi8xs9fnisp8-python3.10-poetry-core-1.7.0.drv'.

[user@system:~]$ nix-store -l /nix/store/0l35ir5wsvaxlx533v6ymi8xs9fnisp8-python3.10-poetry-core-1.7.0.drv
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/9z8f8cqkhbdq6pr4xcmx2c77byk3nfc2-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/vendors/pyproject.toml
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/b4w2fblzs0xfpmr6wp4abka4cmnipr51-0bdf29e9631fda9436066a07ca8e69a4aa97a31e.patch
patching file Makefile
patching file src/poetry/core/_vendor/pkgutil_resolve_name.LICENSE
patching file src/poetry/core/_vendor/pkgutil_resolve_name.py
patching file src/poetry/core/_vendor/vendor.txt
Hunk #1 FAILED at 2.
1 out of 1 hunk FAILED -- saving rejects to file src/poetry/core/_vendor/vendor.txt.rej
```
