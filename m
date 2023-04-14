From: "sioodmy" <sioodmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ledger_agent
Date: Fri, 14 Apr 2023 14:43:09 +0000
Message-ID: <226162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226162
X-GitHub-Login: sioodmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *ledger_agent*

### Build log
```
error: builder for '/nix/store/sfhwha016pvpfd5b9ja7gf96zz7i83mm-python3.10-ledgerblue-0.1.44.drv' failed with exit code 1;
       last 20 log lines:
       > Sourcing setuptools-build-hook
       > Using setuptoolsBuildPhase
       > Using setuptoolsShellHook
       > Sourcing pip-install-hook
       > Using pipInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > unpacking sources
       > unpacking source archive /nix/store/j951wqhh9484rpc9r0hm6d06j3x87fgv-ledgerblue-0.1.44.tar.gz
       > source root is ledgerblue-0.1.44
       > setting SOURCE_DATE_EPOCH to timestamp 1674656162 of file ledgerblue-0.1.44/setup.cfg
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > error in ledgerblue setup command: 'extras_require' must be a dictionary whose values are strings or lists of strings containing valid project/version requirement specifiers.
       > /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/sfhwha016pvpfd5b9ja7gf96zz7i83mm-python3.10-ledgerblue-0.1.44.drv'.
error: 1 dependencies of derivation '/nix/store/ll3273pjll00ap2hwvah21s75yfxqk83-python3.10-ledger_agent-0.9.0.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@mmahut @hkjn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.10-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230412.fe2ecaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/smqnlsl2d5b0ig64dp61hf0hjn5f91bg-source````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226162
