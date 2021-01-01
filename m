From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 01 Jan 2021 01:21:48 +0000
Message-ID: <108041.c753237236@nixpkgs.nixlore.dev>
In-Reply-To: <108041@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#issuecomment-753237236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108041` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- asymptote
- backintime
- backintime-qt
- cq-editor
- frescobaldi
- gmic-qt-krita
- gnuradio
- gnuradio-unwrapped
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

  70 packages failed to build:

- anki
- convertall
- electrum
- flent
- inkcut
- kcc
- mkchromecast
- mnemosyne
- nagstamon
- nanovna-saver
- plover.dev
- python37Packages.ansible-kernel
- python37Packages.enamlx
- python37Packages.jupyter
- python37Packages.lightparam
- python37Packages.mayavi
- python37Packages.poppler-qt5
- python37Packages.pyqt5
- python37Packages.pyqt5_with_qtmultimedia
- python37Packages.pyqt5_with_qtwebkit
- python37Packages.pyqtgraph
- python37Packages.pyqtwebengine
- python37Packages.qimage2ndarray
- python37Packages.qreactor
- python37Packages.qscintilla-qt5
- python37Packages.qtconsole
- python37Packages.quamash
- python37Packages.stytra
- python37Packages.vega
- python37Packages.weboob
- python38Packages.ansible-kernel
- python38Packages.enamlx
- python38Packages.jupyter
- python38Packages.lightparam
- python38Packages.mayavi
- python38Packages.poppler-qt5
- python38Packages.pyqt5
- python38Packages.pyqt5_with_qtmultimedia
- python38Packages.pyqt5_with_qtwebkit
- python38Packages.pyqtgraph
- python38Packages.pyqtwebengine
- python38Packages.qimage2ndarray
- python38Packages.qreactor
- python38Packages.qscintilla-qt5
- python38Packages.qtconsole
- python38Packages.quamash
- python38Packages.stytra
- python38Packages.vega
- python38Packages.weboob
- python39Packages.ansible-kernel
- python39Packages.enamlx
- python39Packages.jupyter
- python39Packages.lightparam
- python39Packages.poppler-qt5
- python39Packages.pyqt5
- python39Packages.pyqt5_with_qtmultimedia
- python39Packages.pyqt5_with_qtwebkit
- python39Packages.pyqtgraph
- python39Packages.pyqtwebengine
- python39Packages.qimage2ndarray
- python39Packages.qreactor
- python39Packages.qscintilla-qt5
- python39Packages.qtconsole
- python39Packages.quamash
- python39Packages.weboob
- qnotero
- qpaeq
- qutebrowser
- retext
- webmacs

  3 packages built:

- python37Packages.sip5
- python38Packages.sip5
- python39Packages.sip5
```
builder for '/nix/store/dg28hdrhvpd5djsc81dpra0h2l1d6hfw-python3.8-python-markdown-math-0.8.drv' failed with exit code 1; last 10 log lines:                                                     \text{one more math block}                                                                                                                                                                 </script>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         ----------------------------------------------------------------------                                                                                                                      Ran 18 tests in 0.023s                                                                                                                                                                                                                                                                                                                                                                  FAILED (failures=1)                                                                                                                                                                         Test failed: <unittest.runner.TextTestResult run=18 errors=0 failures=1>                                                                                                                    error: Test failed: <unittest.runner.TextTestResult run=18 errors=0 failures=1>                                                                                                           error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/asmc5kxnrh7w1lva2vnf7h7gahai421l-python3.8-Markups-3.0.0.drv' failed to build                                                                      error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuilder for '/nix/store/av5rmn1ldknx758k2zg6cd0nblbll23z-python3.8-requests-kerberos-0.12.0.drv' failed with exit code 1; last 10 log lines:                                                      import winkerberos as kerberos  # On Windows                                                                                                                                            ModuleNotFoundError: No module named 'winkerberos'                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ----------------------------------------------------------------------                                                                                                                      Ran 5 tests in 0.001s                                                                                                                                                                                                                                                                                                                                                                   FAILED (errors=5)                                                                                                                                                                           Test failed: <unittest.runner.TextTestResult run=5 errors=5 failures=0>                                                                                                                     error: Test failed: <unittest.runner.TextTestResult run=5 errors=5 failures=0>                                                                                                            error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuilder for '/nix/store/in0yygvy7m8djarsdal3527lq43irgdn-qtbase-5.12.9.drv' failed with exit code 1; last 10 log lines:                                                                       applying patch /nix/store/d8nj29wc99kwsj5qkhdihr956wkfd3jy-0001-qtbase-mkspecs-mac.patch                                                                                                    patching file mkspecs/common/mac.conf                                                                                                                                                       patching file mkspecs/features/mac/default_post.prf                                                                                                                                         Reversed (or previously applied) patch detected!  Assume -R? [n]                                                                                                                            Apply anyway? [n]                                                                                                                                                                           Skipping patch.                                                                                                                                                                             1 out of 1 hunk ignored -- saving rejects to file mkspecs/features/mac/default_post.prf.rej                                                                                                 patching file mkspecs/features/mac/default_pre.prf                                                                                                                                          patching file mkspecs/features/mac/sdk.mk                                                                                                                                                   patching file mkspecs/features/mac/sdk.prf
```
