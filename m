From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure to build python2.7-billiard-3.3.0.23
Date: Sun, 10 Oct 2021 06:27:53 +0000
Message-ID: <141161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141161
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
building '/nix/store/sy5qf9y6x4mdj0i5qkba4xp10agfwby5-python2.7-billiard-3.3.0.23.drv'...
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
unpacking sources
unpacking source archive /nix/store/z9vvnpkbhmwrn12hzkgcpl82v23w43l9-billiard-3.3.0.23.tar.gz
source root is billiard-3.3.0.23
setting SOURCE_DATE_EPOCH to timestamp 1457056876 of file billiard-3.3.0.23/setup.cfg
patching sources
applying patch /nix/store/xpy6ik82mi93p837fx616wj7c4c9wccx-a508ebafadcfe2e25554b029593f3e66d01ede6c.patch
patching file billiard/compat.py
Hunk #1 FAILED at 220.
1 out of 1 hunk FAILED -- saving rejects to file billiard/compat.py.rej
builder for '/nix/store/sy5qf9y6x4mdj0i5qkba4xp10agfwby5-python2.7-billiard-3.3.0.23.drv' failed with exit code 1
cannot build derivation '/nix/store/01jjg8k85438979zxkzzxs633zxcw4xb-python-2.7.18-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/01jjg8k85438979zxkzzxs633zxcw4xb-python-2.7.18-env.drv' failed
```
### Steps To Reproduce
Build something with a celery 3.1.26.post2 dependency in requirements.txt with mach-nix

### Expected behavior
Successful build

### Screenshots
See above

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141161
