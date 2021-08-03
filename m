From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notmuch doesn't build
Date: Tue, 03 Aug 2021 17:40:31 +0000
Message-ID: <132567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132567
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A python39Packages.notmuch`

### Expected behavior

### Screenshots

### Additional context
```
this derivation will be built:
  /nix/store/agwapq59kc6ijkhgfq2scpy6506l36zf-python3.9-notmuch-0.32.2.drv
building '/nix/store/agwapq59kc6ijkhgfq2scpy6506l36zf-python3.9-notmuch-0.32.2.drv'...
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
unpacking source archive /nix/store/5wkym9dc58531l643vnvni4id9d0i5xy-notmuch-0.32.2.tar.xz
source root is notmuch-0.32.2.tar.xz/bindings/python
chmod: cannot access 'notmuch-0.32.2.tar.xz/bindings/python': No such file or directory
error: builder for '/nix/store/agwapq59kc6ijkhgfq2scpy6506l36zf-python3.9-notmuch-0.32.2.drv' failed with exit code 1;
       last 10 log lines:
       > Using setuptoolsShellHook
       > Sourcing pip-install-hook
       > Using pipInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > unpacking sources
       > unpacking source archive /nix/store/5wkym9dc58531l643vnvni4id9d0i5xy-notmuch-0.32.2.tar.xz
       > source root is notmuch-0.32.2.tar.xz/bindings/python
       > chmod: cannot access 'notmuch-0.32.2.tar.xz/bindings/python': No such file or directory
       For full logs, run 'nix log /nix/store/agwapq59kc6ijkhgfq2scpy6506l36zf-python3.9-notmuch-0.32.2.drv'.
```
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/5wkym9dc58531l643vnvni4id9d0i5xy-notmuch-0.32.2.tar.xz
source root is notmuch-0.32.2.tar.xz/bindings/python
chmod: cannot access 'notmuch-0.32.2.tar.xz/bindings/python': No such file or directory
```
### Notify maintainers

cc maybe @flokli @puckipedia

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.14-zen1, NixOS, 21.11.20210724.dd14e5d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.11pre299825.d8079260a30"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132567
