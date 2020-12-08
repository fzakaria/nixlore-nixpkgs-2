From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flask-appbuilder: fix flask-babel dep
Date: Tue, 08 Dec 2020 19:59:44 +0000
Message-ID: <106369.c740942529@nixpkgs.nixlore.dev>
In-Reply-To: <106369@nixpkgs.nixlore.dev>
References: <106369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106369#issuecomment-740942529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106369` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- apache-airflow (python37Packages.apache-airflow)

  3 packages built:

- python37Packages.flask-appbuilder
- python38Packages.flask-appbuilder
- python39Packages.flask-appbuilder
```
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
ImportError while loading conftest '/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-python3.7-Shapely-1.7.1.drv-0/Shapely-1.7.1/tests/conftest.py'.
tests/__init__.py:4: in <module>
    from shapely.geos import geos_version_string, lgeos, WKTWriter
/nix/store/wrbhvn34s59zb122w1p56c98xa8ylxyi-python3.7-Shapely-1.7.1/lib/python3.7/site-packages/shapely/geos.py:65: in <module>
    free = CDLL('/nix/store/f9bhb6zyyyyxwvfasab78ixkdkc76d38-Libsystem-osx-10.12.6/lib/libc.dylib').free
/nix/store/z1i87c51s6vvx544xh7yqgvfgzcb9hkj-python3-3.7.9/lib/python3.7/ctypes/__init__.py:364: in __init__
    self._handle = _dlopen(self._name, mode)
E   OSError: dlopen(/nix/store/f9bhb6zyyyyxwvfasab78ixkdkc76d38-Libsystem-osx-10.12.6/lib/libc.dylib, 6): image not found
builder for '/nix/store/b8hj7fj4vy8dh866nq0qc00284w2wsg3-python3.7-Shapely-1.7.1.drv' failed with exit code 4
cannot build derivation '/nix/store/rnlwrw2m8drl0zrpljy608jzchbgfr2m-python3.7-flask-admin-1.5.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rvw0ybdkp1b778vrkv95365l3zi1kc8v-python3.7-apache-airflow-1.10.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rvw0ybdkp1b778vrkv95365l3zi1kc8v-python3.7-apache-airflow-1.10.5.drv' faile
```
