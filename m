From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.apache-beam` build failure on x86_64-linux as of `e29253ad`
Date: Sun, 10 Apr 2022 13:07:42 +0000
Message-ID: <167445.c1094271494@nixpkgs.nixlore.dev>
In-Reply-To: <167445@nixpkgs.nixlore.dev>
References: <167445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167445#issuecomment-1094271494
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, building `jupyter_console` throws this same issue https://github.com/NixOS/nixpkgs/pull/163528

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wjisvsaib4aqvc9hb3ipiasrdzclc4mc-source
source root is source/sdks/python
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/sdks/python/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/2yp8hlrs5607abnkg476aha1pnwmyn1k-relax-deps.patch
patching file setup.py
Hunk #1 FAILED at 136.
1 out of 1 hunk FAILED -- saving rejects to file setup.py.rej
```
