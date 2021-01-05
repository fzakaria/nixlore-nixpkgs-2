From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.bash_kernel doesn't build
Date: Tue, 05 Jan 2021 19:26:28 +0000
Message-ID: <108503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108503
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Bash kernel for Jupyter does not build:
```
building '/nix/store/jvlmbp7w31fpav3ajp020lims3jkvdfa-python3.7-bash_kernel-0.7.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing flit-build-hook
Using flitBuildPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/1hyqghh1khbcq8pblaa1v157v5r27jl7-bash_kernel-0.7.1.tar.gz
source root is bash_kernel-0.7.1
setting SOURCE_DATE_EPOCH to timestamp 1503827773 of file bash_kernel-0.7.1/bash_kernel/kernel.py
patching sources
applying patch /nix/store/yq5qiw6ppspjnhws42vswvlh3l7ml3hq-69.diff
patching file bash_kernel/kernel.py
configuring
no configure script, doing nothing
building
Executing flitBuildPhase
Config file pyproject.toml does not exist
builder for '/nix/store/jvlmbp7w31fpav3ajp020lims3jkvdfa-python3.7-bash_kernel-0.7.1.drv' failed with exit code 1
error: build of '/nix/store/jvlmbp7w31fpav3ajp020lims3jkvdfa-python3.7-bash_kernel-0.7.1.drv' failed
```


**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -p python37Packages.bash_kernel
```

**Notify maintainers**
@zimbatm 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1127.19.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.8 (Maipo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.03pre261451.f53c431645d"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pythonPackages.bash_kernel
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108503
