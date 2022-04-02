From: "polachok" <polachok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.twisted fails to build on darwin
Date: Sat, 02 Apr 2022 08:56:34 +0000
Message-ID: <166912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166912
X-GitHub-Login: polachok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
python39Packages.twisted fails to build on darwin

### Steps To Reproduce
Steps to reproduce the behavior:

`nix-env -iA nixpkgs.python39Packages.twisted`

### Expected behavior
install succeeds

### Additional context
```
nix-env -iA nixpkgs.python39Packages.twisted
installing 'python3.9-Twisted-21.7.0'
this derivation will be built:
  /nix/store/8mjr8ynaz4i6a8vz1qlmj1qzvl4ccwsd-python3.9-Twisted-21.7.0.drv
building '/nix/store/8mjr8ynaz4i6a8vz1qlmj1qzvl4ccwsd-python3.9-Twisted-21.7.0.drv'...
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
unpacking sources
unpacking source archive /nix/store/vjxb8j9kpcmzvlm9crrfc38vzzsxcn3k-Twisted-21.7.0.tar.gz
source root is Twisted-21.7.0
setting SOURCE_DATE_EPOCH to timestamp 1627461731 of file Twisted-21.7.0/setup.cfg
patching sources
applying patch /nix/store/4fscdq7nf4mzb07gc2h9c9sf3z6a8w8l-CVE-2022-21712.patch
patching file src/twisted/web/client.py
Hunk #1 FAILED at 10.
Hunk #2 FAILED at 25.
Hunk #3 succeeded at 2109 (offset -1 lines).
Hunk #4 succeeded at 2132 (offset -1 lines).
Hunk #5 succeeded at 2154 (offset -1 lines).
Hunk #6 succeeded at 2207 (offset -1 lines).
2 out of 6 hunks FAILED -- saving rejects to file src/twisted/web/client.py.rej
patching file src/twisted/web/client.py
Hunk #1 FAILED at 10.
Hunk #2 FAILED at 24.
Hunk #3 succeeded at 2110 (offset 10 lines).
Hunk #4 succeeded at 2165 (offset 10 lines).
2 out of 4 hunks FAILED -- saving rejects to file src/twisted/web/client.py.rej
patching file src/twisted/web/iweb.py
patching file src/twisted/web/test/test_agent.py
Hunk #1 FAILED at 5.
Hunk #2 FAILED at 32.
Hunk #3 FAILED at 52.
Hunk #4 succeeded at 2580 (offset -7 lines).
Hunk #5 succeeded at 2622 (offset -7 lines).
Hunk #6 succeeded at 2676 (offset -7 lines).
Hunk #7 succeeded at 2686 (offset -7 lines).
Hunk #8 succeeded at 2713 (offset -7 lines).
3 out of 8 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
patching file src/twisted/web/test/test_agent.py
Hunk #1 succeeded at 2749 (offset -9 lines).
patching file src/twisted/web/test/test_agent.py
Hunk #1 succeeded at 2627 (offset -9 lines).
Hunk #2 succeeded at 2657 (offset -9 lines).
Hunk #3 succeeded at 2719 (offset -9 lines).
Hunk #4 succeeded at 2730 (offset -9 lines).
Hunk #5 succeeded at 2750 (offset -9 lines).
Hunk #6 succeeded at 2999 (offset -9 lines).
Hunk #7 succeeded at 3037 (offset -9 lines).
patching file src/twisted/web/test/test_agent.py
Hunk #1 FAILED at 5.
Hunk #2 FAILED at 38.
Hunk #3 FAILED at 50.
Hunk #4 succeeded at 2665 (offset -9 lines).
Hunk #5 succeeded at 2717 (offset -9 lines).
Hunk #6 succeeded at 2767 (offset -9 lines).
3 out of 6 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
patching file src/twisted/web/test/test_agent.py
Hunk #1 FAILED at 5.
Hunk #2 FAILED at 33.
Hunk #3 succeeded at 102 (offset -8 lines).
Hunk #4 succeeded at 2588 (offset -9 lines).
Hunk #5 succeeded at 2624 (offset -9 lines).
Hunk #6 succeeded at 2713 (offset -9 lines).
Hunk #7 succeeded at 2986 (offset -9 lines).
Hunk #8 succeeded at 3023 (offset -9 lines).
2 out of 8 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
patching file src/twisted/web/test/test_agent.py
Hunk #1 FAILED at 5.
Hunk #2 FAILED at 29.
Hunk #3 succeeded at 2986 (offset 20 lines).
Hunk #4 succeeded at 3026 (offset 20 lines).
2 out of 4 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
patching file src/twisted/web/test/test_agent.py
Hunk #1 FAILED at 8.
Hunk #2 FAILED at 70.
2 out of 2 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
patching file src/twisted/topfiles/10294.bugfix
error: builder for '/nix/store/8mjr8ynaz4i6a8vz1qlmj1qzvl4ccwsd-python3.9-Twisted-21.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #1 FAILED at 5.
       > Hunk #2 FAILED at 29.
       > Hunk #3 succeeded at 2986 (offset 20 lines).
       > Hunk #4 succeeded at 3026 (offset 20 lines).
       > 2 out of 4 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
       > patching file src/twisted/web/test/test_agent.py
       > Hunk #1 FAILED at 8.
       > Hunk #2 FAILED at 70.
       > 2 out of 2 hunks FAILED -- saving rejects to file src/twisted/web/test/test_agent.py.rej
       > patching file src/twisted/topfiles/10294.bugfix
       For full logs, run 'nix log /nix/store/8mjr8ynaz4i6a8vz1qlmj1qzvl4ccwsd-python3.9-Twisted-21.7.0.drv'.
```

### Notify maintainers
@mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"home-manager-21.11, nixpkgs-21.11.336755.efea022d6fe, nixpkgs-unstable-22.05pre363562.30d3d79b7d3"`
 - channels(plhk): `"home-manager-21.11, nixpkgs-21.11.336755.efea022d6fe, nixpkgs-unstable-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/Users/plhk/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166912
