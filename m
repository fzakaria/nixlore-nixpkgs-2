From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt515.qtwebengine: update darwin patches
Date: Sat, 23 Jan 2021 20:05:33 +0000
Message-ID: <110605.c766171534@nixpkgs.nixlore.dev>
In-Reply-To: <110605@nixpkgs.nixlore.dev>
References: <110605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110605#issuecomment-766171534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110605` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

13 packages marked as broken and skipped:

- cq-editor
- falkon
- frescobaldi
- ghostwriter
- hydrus
- multibootusb
- python37Packages.foxdot
- python37Packages.tumpa
- python38Packages.foxdot
- python38Packages.tumpa
- python39Packages.foxdot
- python39Packages.tumpa
- sl1-to-photon

  3 packages failed to build and already failed to build on hydra master:

- mellowplayer: log https://termbin.com/rzkg <https://termbin.com/rzkg>
- mnemosyne: log https://termbin.com/5ntr <https://termbin.com/5ntr>
- qsyncthingtray: log https://termbin.com/7ct4 <https://termbin.com/7ct4>

  9 packages failed to build and are new build failures:

- qt514.qtwebengine: log https://termbin.com/z4da <https://termbin.com/z4da>
- (libsForQt514.qtwebengine): log was empty
- qt514.qtwebview: log was empty
- (libsForQt514.qtwebview): log was empty
- qt515.qtwebengine: log https://termbin.com/yjlv <https://termbin.com/yjlv>
- (libsForQt515.qtwebengine): log was empty
- qt515.qtwebview: log was empty
- (libsForQt515.qtwebview): log was empty
- python-qt: log was empty

8 packages built:

- anki
- qt5.qtwebengine (libsForQt5.qtwebengine ,qt512.qtwebengine)
- qt5.qtwebview (libsForQt5.qtwebview ,qt512.qtwebview)
- python37Packages.pyqtwebengine
- python38Packages.pyqtwebengine
- python39Packages.pyqtwebengine
- qutebrowser
- webmacs
