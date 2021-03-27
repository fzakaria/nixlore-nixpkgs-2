From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pygments: add patch for CVE-2021-27291
Date: Sat, 27 Mar 2021 19:01:46 +0000
Message-ID: <117810.c808787254@nixpkgs.nixlore.dev>
In-Reply-To: <117810@nixpkgs.nixlore.dev>
References: <117810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117810#issuecomment-808787254
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117810` at a5ed349b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  563 packages marked as broken and skipped:

- Literate
- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- alliance
- amsn
- appleseed
- arora
- autotrace
- ...

  18673 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric
- MMA
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- SDL
- ...

  105 packages built successfully:

- desktop-file-utils
- fontconfig
- gd
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gnome2.libIDL
- gts
- libva-minimal
- python37Packages.Babel
- python37Packages.alabaster
- python37Packages.apipkg
- python37Packages.async_generator
- python37Packages.click
- python37Packages.execnet
- python37Packages.flake8
- python37Packages.flaky
- python37Packages.freezegun
- python37Packages.gunicorn
- python37Packages.iso8601
- python37Packages.jdcal
- python37Packages.jinja2
- python37Packages.jsonpickle
- python37Packages.junit-xml
- python37Packages.mccabe
- python37Packages.psutil
- python37Packages.py-cpuinfo
- python37Packages.pygments
- python37Packages.pytest (python37Packages.pytest_5)
- python37Packages.pytest-asyncio
- python37Packages.pytest-benchmark
- python37Packages.pytest-expect
- python37Packages.pytest-flake8
- python37Packages.pytest-forked
- python37Packages.pytest-mock
- python37Packages.pytest-relaxed
- python37Packages.pytestCheckHook
- python37Packages.pytest_xdist (python37Packages.pytest_xdist_1)
- python37Packages.pytestcov
- python37Packages.pytestrunner
- python37Packages.simplejson
- python37Packages.webencodings
- python38Packages.Babel
- python38Packages.alabaster
- python38Packages.apipkg
- python38Packages.async_generator
- python38Packages.backcall
- python38Packages.cffi
- python38Packages.chardet
- python38Packages.click
- python38Packages.cryptography
- python38Packages.entrypoints
- python38Packages.execnet
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.fontforge
- python38Packages.freezegun
- python38Packages.gflags
- python38Packages.google_apputils
- python38Packages.gunicorn
- python38Packages.html5lib
- python38Packages.hypothesis
- python38Packages.iso8601
- python38Packages.isort
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.junit-xml
- python38Packages.libevdev
- python38Packages.mccabe
- python38Packages.psutil
- python38Packages.py-cpuinfo
- python38Packages.pyasn1-modules
- python38Packages.pyftpdlib
- python38Packages.pygments
- python38Packages.pyopenssl
- python38Packages.pyroma
- python38Packages.pytest (python38Packages.pytest_5)
- python38Packages.pytest-asyncio
- python38Packages.pytest-benchmark
- python38Packages.pytest-expect
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-mock
- python38Packages.pytest-relaxed
- python38Packages.pytestCheckHook
- python38Packages.pytest_xdist (python38Packages.pytest_xdist_1)
- python38Packages.pytestcache
- python38Packages.pytestcov
- python38Packages.pytestrunner
- python38Packages.requests
- python38Packages.responses
- python38Packages.service-identity
- python38Packages.simplejson
- python38Packages.sphinx
- python38Packages.sshpubkeys
- python38Packages.text-unidecode
- python38Packages.urllib3
- python38Packages.validators
- python38Packages.webencodings
- python38Packages.whoosh
- shared-mime-info
- tarsnapper
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Pygments/default.nix:35:5:
```
   |
35 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/Pygments/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/Pygments/default.nix:33:0:
```
   |
33 |     description = "A generic syntax highlighter";
   | ^
```
--------

Result of `nixpkgs-review pr 117810` at a5ed349b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  674 packages marked as broken and skipped:

- Literate
- OVMF-CSM
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amsn
- anki
- ankisyncd
- apfelgrid
- ...

  16924 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric
- MMA
- OVMF
- OVMF-secureBoot
- R
- SDL
- SDL2
- ...

  86 packages built successfully:

- gtk-doc (gnome2.gtkdoc)
- python37Packages.alabaster
- python37Packages.apipkg
- python37Packages.async_generator
- python37Packages.click
- python37Packages.entrypoints
- python37Packages.execnet
- python37Packages.flake8
- python37Packages.flaky
- python37Packages.freezegun
- python37Packages.gflags
- python37Packages.google_apputils
- python37Packages.gunicorn
- python37Packages.iso8601
- python37Packages.jdcal
- python37Packages.jinja2
- python37Packages.mccabe
- python37Packages.py-cpuinfo
- python37Packages.pygments
- python37Packages.pytest (python37Packages.pytest_5)
- python37Packages.pytest-asyncio
- python37Packages.pytest-benchmark
- python37Packages.pytest-expect
- python37Packages.pytest-flake8
- python37Packages.pytest-forked
- python37Packages.pytest-mock
- python37Packages.pytest_xdist (python37Packages.pytest_xdist_1)
- python37Packages.pytestcov
- python37Packages.pytestrunner
- python37Packages.simplejson
- python37Packages.webencodings
- python38Packages.Babel
- python38Packages.alabaster
- python38Packages.apipkg
- python38Packages.async_generator
- python38Packages.backcall
- python38Packages.betamax
- python38Packages.cffi
- python38Packages.chardet
- python38Packages.click
- python38Packages.cryptography
- python38Packages.entrypoints
- python38Packages.execnet
- python38Packages.flake8
- python38Packages.flaky
- python38Packages.freezegun
- python38Packages.gflags
- python38Packages.google_apputils
- python38Packages.gunicorn
- python38Packages.html5lib
- python38Packages.hypothesis
- python38Packages.iso8601
- python38Packages.isort
- python38Packages.jdcal
- python38Packages.jinja2
- python38Packages.libevdev
- python38Packages.mccabe
- python38Packages.py-cpuinfo
- python38Packages.pyasn1-modules
- python38Packages.pyftpdlib
- python38Packages.pygments
- python38Packages.pyopenssl
- python38Packages.pyroma
- python38Packages.pytest (python38Packages.pytest_5)
- python38Packages.pytest-asyncio
- python38Packages.pytest-benchmark
- python38Packages.pytest-expect
- python38Packages.pytest-flake8
- python38Packages.pytest-forked
- python38Packages.pytest-mock
- python38Packages.pytest_xdist (python38Packages.pytest_xdist_1)
- python38Packages.pytestcache
- python38Packages.pytestcov
- python38Packages.pytestrunner
- python38Packages.requests
- python38Packages.responses
- python38Packages.send2trash
- python38Packages.service-identity
- python38Packages.simplejson
- python38Packages.sphinx
- python38Packages.text-unidecode
- python38Packages.urllib3
- python38Packages.validators
- python38Packages.webencodings
- python38Packages.whoosh
- tarsnapper

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Pygments/default.nix:35:5:
```
   |
35 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/Pygments/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/Pygments/default.nix:33:0:
```
   |
33 |     description = "A generic syntax highlighter";
   | ^
```
