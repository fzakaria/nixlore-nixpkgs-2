From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] Staging
Date: Mon, 29 Mar 2021 03:56:04 +0000
Message-ID: <117909.c809047833@nixpkgs.nixlore.dev>
In-Reply-To: <117909@nixpkgs.nixlore.dev>
References: <117909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117909#issuecomment-809047833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117909` at 4d12ddff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  556 packages marked as broken and skipped:

- Literate
- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-openj9-bin-13
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- alliance
- ...

  18533 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MMA
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- SDL
- ...

  107 packages built successfully:

- desktop-file-utils
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- glib (gnome2.glib ,gnome3.glib)
- gtk-doc (gnome2.gtkdoc)
- gnome2.libIDL
- gts
- libva-minimal
- python37Packages.Babel
- python37Packages.alabaster
- python37Packages.apipkg
- python37Packages.astor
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
- python37Packages.pyasn1-modules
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
- python38Packages.et_xmlfile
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
- python38Packages.junit-xml
- python38Packages.libevdev
- python38Packages.lxml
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
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  6 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Pygments/default.nix:35:5:
```
   |
35 |     maintainers = with lib.maintainers; [ ];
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
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/Pygments/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/Pygments/default.nix:35:5:
```
   |
35 |     maintainers = with lib.maintainers; [ ];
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
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/Pygments/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
