From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pip-tools: Fails to build
Date: Sun, 31 Jul 2022 11:53:29 +0000
Message-ID: <184205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184205
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. `nix-shell -p python310Packages.pip-tools`

### Build log
```
this derivation will be built:
  /nix/store/fslb0k4hqwxj3bik2v9l1p1fiirnv2q0-python3.10-pip-tools-6.8.0.drv
building '/nix/store/fslb0k4hqwxj3bik2v9l1p1fiirnv2q0-python3.10-pip-tools-6.8.0.drv'...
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
unpacking sources
unpacking source archive /nix/store/rfwixaj353yxcd1ny9mn74dij9iqmlgq-pip-tools-6.8.0.tar.gz
source root is pip-tools-6.8.0
setting SOURCE_DATE_EPOCH to timestamp 1656581087 of file pip-tools-6.8.0/setup.cfg
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/piptools
copying piptools/writer.py -> build/lib/piptools
copying piptools/utils.py -> build/lib/piptools
copying piptools/sync.py -> build/lib/piptools
copying piptools/subprocess_utils.py -> build/lib/piptools
copying piptools/resolver.py -> build/lib/piptools
copying piptools/logging.py -> build/lib/piptools
copying piptools/locations.py -> build/lib/piptools
copying piptools/exceptions.py -> build/lib/piptools
copying piptools/cache.py -> build/lib/piptools
copying piptools/__main__.py -> build/lib/piptools
copying piptools/__init__.py -> build/lib/piptools
creating build/lib/piptools/scripts
copying piptools/scripts/sync.py -> build/lib/piptools/scripts
copying piptools/scripts/compile.py -> build/lib/piptools/scripts
copying piptools/scripts/__init__.py -> build/lib/piptools/scripts
creating build/lib/piptools/repositories
copying piptools/repositories/pypi.py -> build/lib/piptools/repositories
copying piptools/repositories/local.py -> build/lib/piptools/repositories
copying piptools/repositories/base.py -> build/lib/piptools/repositories
copying piptools/repositories/__init__.py -> build/lib/piptools/repositories
creating build/lib/piptools/_compat
copying piptools/_compat/pip_compat.py -> build/lib/piptools/_compat
copying piptools/_compat/click.py -> build/lib/piptools/_compat
copying piptools/_compat/__init__.py -> build/lib/piptools/_compat
/nix/store/ik0z9h55lf5dhfzm63s0dcd6pmpicz10-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
installing to build/bdist.linux-aarch64/wheel
running install
running install_lib
creating build/bdist.linux-aarch64
creating build/bdist.linux-aarch64/wheel
creating build/bdist.linux-aarch64/wheel/piptools
creating build/bdist.linux-aarch64/wheel/piptools/_compat
copying build/lib/piptools/_compat/__init__.py -> build/bdist.linux-aarch64/wheel/piptools/_compat
copying build/lib/piptools/_compat/click.py -> build/bdist.linux-aarch64/wheel/piptools/_compat
copying build/lib/piptools/_compat/pip_compat.py -> build/bdist.linux-aarch64/wheel/piptools/_compat
creating build/bdist.linux-aarch64/wheel/piptools/repositories
copying build/lib/piptools/repositories/__init__.py -> build/bdist.linux-aarch64/wheel/piptools/repositories
copying build/lib/piptools/repositories/base.py -> build/bdist.linux-aarch64/wheel/piptools/repositories
copying build/lib/piptools/repositories/local.py -> build/bdist.linux-aarch64/wheel/piptools/repositories
copying build/lib/piptools/repositories/pypi.py -> build/bdist.linux-aarch64/wheel/piptools/repositories
creating build/bdist.linux-aarch64/wheel/piptools/scripts
copying build/lib/piptools/scripts/__init__.py -> build/bdist.linux-aarch64/wheel/piptools/scripts
copying build/lib/piptools/scripts/compile.py -> build/bdist.linux-aarch64/wheel/piptools/scripts
copying build/lib/piptools/scripts/sync.py -> build/bdist.linux-aarch64/wheel/piptools/scripts
copying build/lib/piptools/__init__.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/__main__.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/cache.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/exceptions.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/locations.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/logging.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/resolver.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/subprocess_utils.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/sync.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/utils.py -> build/bdist.linux-aarch64/wheel/piptools
copying build/lib/piptools/writer.py -> build/bdist.linux-aarch64/wheel/piptools
running install_egg_info
running egg_info
writing pip_tools.egg-info/PKG-INFO
writing dependency_links to pip_tools.egg-info/dependency_links.txt
writing entry points to pip_tools.egg-info/entry_points.txt
writing requirements to pip_tools.egg-info/requires.txt
writing top-level names to pip_tools.egg-info/top_level.txt
reading manifest file 'pip_tools.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'pip_tools.egg-info/SOURCES.txt'
Copying pip_tools.egg-info to build/bdist.linux-aarch64/wheel/pip_tools-6.8.0-py3.10.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-aarch64/wheel/pip_tools-6.8.0.dist-info/WHEEL
creating 'dist/pip_tools-6.8.0-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'piptools/__init__.py'
adding 'piptools/__main__.py'
adding 'piptools/cache.py'
adding 'piptools/exceptions.py'
adding 'piptools/locations.py'
adding 'piptools/logging.py'
adding 'piptools/resolver.py'
adding 'piptools/subprocess_utils.py'
adding 'piptools/sync.py'
adding 'piptools/utils.py'
adding 'piptools/writer.py'
adding 'piptools/_compat/__init__.py'
adding 'piptools/_compat/click.py'
adding 'piptools/_compat/pip_compat.py'
adding 'piptools/repositories/__init__.py'
adding 'piptools/repositories/base.py'
adding 'piptools/repositories/local.py'
adding 'piptools/repositories/pypi.py'
adding 'piptools/scripts/__init__.py'
adding 'piptools/scripts/compile.py'
adding 'piptools/scripts/sync.py'
adding 'pip_tools-6.8.0.dist-info/LICENSE'
adding 'pip_tools-6.8.0.dist-info/METADATA'
adding 'pip_tools-6.8.0.dist-info/WHEEL'
adding 'pip_tools-6.8.0.dist-info/entry_points.txt'
adding 'pip_tools-6.8.0.dist-info/top_level.txt'
adding 'pip_tools-6.8.0.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/pip-tools-6.8.0/dist /build/pip-tools-6.8.0
Processing ./pip_tools-6.8.0-py3-none-any.whl
Requirement already satisfied: setuptools in /nix/store/ik0z9h55lf5dhfzm63s0dcd6pmpicz10-python3.10-setuptools-63.2.0/lib/python3.10/site-packages (from pip-tools==6.8.0) (63.2.0.post0)
Requirement already satisfied: pip>=21.2 in /nix/store/g7nqd95my6sdv402s9z11qrix6c1yazs-python3.10-pip-22.1.2/lib/python3.10/site-packages (from pip-tools==6.8.0) (22.1.2)
ERROR: Could not find a version that satisfies the requirement build (from pip-tools) (from versions: none)
ERROR: No matching distribution found for build

error: builder for '/nix/store/fslb0k4hqwxj3bik2v9l1p1fiirnv2q0-python3.10-pip-tools-6.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/pip-tools-6.8.0/dist /build/pip-tools-6.8.0
       > Processing ./pip_tools-6.8.0-py3-none-any.whl
       > Requirement already satisfied: setuptools in /nix/store/ik0z9h55lf5dhfzm63s0dcd6pmpicz10-python3.10-setuptools-63.2.0/lib/python3.10/site-packages (from pip-tools==6.8.0) (63.2.0.post0)
       > Requirement already satisfied: pip>=21.2 in /nix/store/g7nqd95my6sdv402s9z11qrix6c1yazs-python3.10-pip-22.1.2/lib/python3.10/site-packages (from pip-tools==6.8.0) (22.1.2)
       > ERROR: Could not find a version that satisfies the requirement build (from pip-tools) (from versions: none)
       > ERROR: No matching distribution found for build
       > 
       For full logs, run 'nix log /nix/store/fslb0k4hqwxj3bik2v9l1p1fiirnv2q0-python3.10-pip-tools-6.8.0.drv'.
```

### Additional context

I was trying to use this in a flake, but apparently it doesn't work in any context.

The error is somewhat unclear to me; not sure what's wrong.

### Notify maintainers

@zimbatm @mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/w172a6zc5b7s62nqba0kzdwcp9xrd5jw-nix-info
copying path '/nix/store/w172a6zc5b7s62nqba0kzdwcp9xrd5jw-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.17.0-rc7-asahi-next-20220310-5-2-ARCH, Arch Linux ARM, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(hugo): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/hugo/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184205
