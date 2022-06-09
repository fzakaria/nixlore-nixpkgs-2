From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3Packages.bootstrapped-pip fails to build
Date: Thu, 09 Jun 2022 09:10:41 +0000
Message-ID: <150818.c1150871008@nixpkgs.nixlore.dev>
In-Reply-To: <150818@nixpkgs.nixlore.dev>
References: <150818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150818#issuecomment-1150871008
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ nix-build -A pypy3Packages.bootstrapped-pip
this derivation will be built:
  /nix/store/swshh82vrqkfsdqg9mskdipy0fxjpc1a-pypy3.8-bootstrapped-pip-22.0.4.drv
these 4 paths will be fetched (24.18 MiB download, 132.93 MiB unpacked):
  /nix/store/1h5g5p34qp1v2m1sxm0lqkq6xibqxpsp-pip-install-hook
  /nix/store/61mkqrly3l3d0wg3knjmnd3rjanla2ad-pypy3-7.3.7
  /nix/store/6xlx0fqik037780jwbvqh7ri0is62g9b-setuptools-61.2.0-sdist.tar.gz
  /nix/store/8jfy19g5y6nmz2wwgjh1xzsancs7i4k2-setuptools-setup-hook
copying path '/nix/store/6xlx0fqik037780jwbvqh7ri0is62g9b-setuptools-61.2.0-sdist.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/61mkqrly3l3d0wg3knjmnd3rjanla2ad-pypy3-7.3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/8jfy19g5y6nmz2wwgjh1xzsancs7i4k2-setuptools-setup-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/1h5g5p34qp1v2m1sxm0lqkq6xibqxpsp-pip-install-hook' from 'https://cache.nixos.org'...
building '/nix/store/swshh82vrqkfsdqg9mskdipy0fxjpc1a-pypy3.8-bootstrapped-pip-22.0.4.drv'...
Sourcing pip-install-hook
Sourcing setuptools-build-hook
Using setuptoolsShellHook
unpacking sources
unpacking source archive /nix/store/3dki8ikais8yg1npyrznzd39vpg66d79-wheel-0.37.1-source
unpacking source archive /nix/store/ry8d2lgffkbf4dn7rqv4snlcxakgrm15-pip-22.0.4-source
unpacking source archive /nix/store/6xlx0fqik037780jwbvqh7ri0is62g9b-setuptools-61.2.0-sdist.tar.gz
source root is .
patching sources
configuring
no configure script, doing nothing
installing
Building setuptools wheel...
/build/setuptools /build
Processing /build/setuptools
  Preparing metadata (setup.py) ... done
Using legacy 'setup.py install' for setuptools, since package 'wheel' is not installed.
Installing collected packages: setuptools
  Running setup.py install for setuptools ... done
Successfully installed setuptools-61.2.0.post0
/build
Building wheel wheel...
/build/wheel /build
Processing /build/wheel
  Preparing metadata (setup.py) ... done
Using legacy 'setup.py install' for wheel, since package 'wheel' is not installed.
Installing collected packages: wheel
  Running setup.py install for wheel ... done
Successfully installed wheel-0.37.1
/build
Building pip wheel...
/build/pip /build
Processing /build/pip
  Preparing metadata (pyproject.toml) ... error
  error: subprocess-exited-with-error
  
  Preparing metadata (pyproject.toml) did not run successfully.
  exit code: 1
  
  [31 lines of output]
  running dist_info
  creating /build/pip-modern-metadata-9m64ue0z/pip.egg-info
  writing /build/pip-modern-metadata-9m64ue0z/pip.egg-info/PKG-INFO
  writing dependency_links to /build/pip-modern-metadata-9m64ue0z/pip.egg-info/dependency_links.txt
  writing entry points to /build/pip-modern-metadata-9m64ue0z/pip.egg-info/entry_points.txt
  writing top-level names to /build/pip-modern-metadata-9m64ue0z/pip.egg-info/top_level.txt
  writing manifest file '/build/pip-modern-metadata-9m64ue0z/pip.egg-info/SOURCES.txt'
  reading manifest file '/build/pip-modern-metadata-9m64ue0z/pip.egg-info/SOURCES.txt'
  reading manifest template 'MANIFEST.in'
  warning: no files found matching 'docs/docutils.conf'
  warning: no previously-included files found matching '.coveragerc'
  warning: no previously-included files found matching '.mailmap'
  warning: no previously-included files found matching '.appveyor.yml'
  warning: no previously-included files found matching '.readthedocs.yml'
  warning: no previously-included files found matching '.pre-commit-config.yaml'
  warning: no previously-included files found matching 'tox.ini'
  warning: no previously-included files found matching 'noxfile.py'
  warning: no files found matching '*.css' under directory 'docs'
  warning: no previously-included files found matching 'src/pip/_vendor/six'
  warning: no previously-included files found matching 'src/pip/_vendor/six/moves'
  warning: no previously-included files matching '*.pyi' found under directory 'src/pip/_vendor'
  no previously-included directories found matching '.github'
  no previously-included directories found matching 'docs/build'
  no previously-included directories found matching 'news'
  no previously-included directories found matching 'tasks'
  no previously-included directories found matching 'tests'
  no previously-included directories found matching 'tools'
  adding license file 'LICENSE.txt'
  writing manifest file '/build/pip-modern-metadata-9m64ue0z/pip.egg-info/SOURCES.txt'
  creating '/build/pip-modern-metadata-9m64ue0z/pip.dist-info'
  error: invalid command 'bdist_wheel'
  [end of output]
  
  note: This error originates from a subprocess, and is likely not a problem with pip.
error: metadata-generation-failed

Encountered error while generating package metadata.

See above for output.

note: This is an issue with the package mentioned above, not pip.
hint: See above for details
```
