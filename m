From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 07 Jan 2021 15:12:49 +0000
Message-ID: <108041.c756176259@nixpkgs.nixlore.dev>
In-Reply-To: <108041@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#issuecomment-756176259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108041` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

17 packages marked as broken and skipped:

- asymptote
- backintime
- backintime-qt
- cq-editor
- frescobaldi
- gmic-qt-krita
- multibootusb
- openshot-qt
- persepolis
- picard
- python37Packages.binwalk-full
- python37Packages.skein
- python38Packages.binwalk-full
- python38Packages.skein
- python39Packages.binwalk-full
- python39Packages.skein
- virtscreen

  20 packages failed to build and are new build failures:

- anki: log was empty
- flent: log https://hastebin.com/raw/ogirodupop <https://hastebin.com/raw/ogirodupop>
- gnuradio: log was empty
- gnuradio-unwrapped: log https://hastebin.com/raw/obulekopoz <https://hastebin.com/raw/obulekopoz>
- mnemosyne: log was empty
- nagstamon: log was empty
- plover.dev: log https://hastebin.com/raw/uhixuqituq <https://hastebin.com/raw/uhixuqituq>
- python37Packages.poppler-qt5: log https://hastebin.com/raw/vujuqokawa <https://hastebin.com/raw/vujuqokawa>
- python37Packages.pyqt5_with_qtwebkit: log was empty
- python37Packages.qscintilla-qt5: log https://hastebin.com/raw/vetemivolu <https://hastebin.com/raw/vetemivolu>
- python37Packages.weboob: log was empty
- python38Packages.poppler-qt5: log https://hastebin.com/raw/vahemeqiva <https://hastebin.com/raw/vahemeqiva>
- python38Packages.pyqt5_with_qtwebkit: log was empty
- python38Packages.qscintilla-qt5: log https://hastebin.com/raw/uzesususov <https://hastebin.com/raw/uzesususov>
- python38Packages.weboob: log was empty
- python39Packages.poppler-qt5: log https://hastebin.com/raw/anixogazoz <https://hastebin.com/raw/anixogazoz>
- python39Packages.pyqt5_with_qtwebkit: log was empty
- python39Packages.qscintilla-qt5: log https://hastebin.com/raw/acaramipud <https://hastebin.com/raw/acaramipud>
- python39Packages.weboob: log was empty
- retext: log was empty

55 packages built:

- convertall
- electrum
- inkcut
- kcc
- mkchromecast
- nanovna-saver
- python37Packages.ansible-kernel
- python37Packages.enamlx
- python37Packages.jupyter
- python37Packages.lightparam
- python37Packages.mayavi
- python37Packages.pyqt5
- python37Packages.pyqt5_with_qtmultimedia
- python37Packages.pyqtgraph
- python37Packages.pyqtwebengine
- python37Packages.qimage2ndarray
- python37Packages.qreactor
- python37Packages.qtconsole
- python37Packages.quamash
- python37Packages.sip5
- python37Packages.stytra
- python37Packages.vega
- python38Packages.ansible-kernel
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
- python38Packages.mayavi
- python38Packages.pyqt5
- python38Packages.pyqt5_with_qtmultimedia
- python38Packages.pyqtgraph
- python38Packages.pyqtwebengine
- python38Packages.qimage2ndarray
- python38Packages.qreactor
- python38Packages.qtconsole
- python38Packages.quamash
- python38Packages.sip5
- python38Packages.stytra
- python38Packages.vega
- python39Packages.ansible-kernel
- python39Packages.enamlx
- python39Packages.jupyter
- python39Packages.lightparam
- python39Packages.pyqt5
- python39Packages.pyqt5_with_qtmultimedia
- python39Packages.pyqtgraph
- python39Packages.pyqtwebengine
- python39Packages.qimage2ndarray
- python39Packages.qreactor
- python39Packages.qtconsole
- python39Packages.quamash
- python39Packages.sip5
- qnotero
- qpaeq
- qutebrowser
- webmacs

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

kcc:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.qimage2ndarray:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.qreactor:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.sip5:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.qimage2ndarray:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.qreactor:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.sip5:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.qimage2ndarray:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.qreactor:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.sip5:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

qnotero:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
