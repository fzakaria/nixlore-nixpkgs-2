From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.network_cmds: fix build on aarch64-darwin
Date: Sun, 03 Jul 2022 03:00:14 +0000
Message-ID: <179971.c1173001452@nixpkgs.nixlore.dev>
In-Reply-To: <179971@nixpkgs.nixlore.dev>
References: <179971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179971#issuecomment-1173001452
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

65 packages updated:
acme.sh anki unixtools.arp (481.20.1 → 606.40.2) cargo-valgrind cvsq frescobaldi ghostwriter gitolite hyprspace unixtools.ifconfig (481.20.1 → 606.40.2) iodine-unstable libinsane MellowPlayer merkaartor mindforger mnemosyne unixtools.netstat (481.20.1 → 606.40.2) nettools nmapsi4 onionshare openconnect openconnect openconnect openconnect-unstable openconnect-unstable PageEdit unixtools.ping (481.20.1 → 606.40.2) plex-media-player plm pyside2 pyside2 pyside2-tools pyside2-tools python-qt python3.10-hydrus python3.10-magicgui python3.10-napari-npe2 python3.10-PyQtWebEngine python3.10-tumpa python3.9-magicgui python3.9-napari-npe2 python3.9-PyQtWebEngine python3.9-tumpa qsyncthingtray qt-full qt-full qt-full qtwebengine qtwebengine qtwebengine qtwebview qtwebview qtwebview qutebrowser unixtools.route (481.20.1 → 606.40.2) sl1-to-photon swtpm swtpm testssl.sh tinystatus-unstable valgrind valgrind vivisect vpnc-scripts-unstable webmacs

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/macbookair/.cache/nixpkgs-review/rev-28d25e1542086c86016da83287cd2a3beb2676e5-1/build.nix
49 packages marked as broken and skipped:
PageEdit acme-sh anki cargo-valgrind frescobaldi ghostwriter hydrus libinsane libsForQt5.full libsForQt5.qt5.qtwebengine libsForQt5.qt5.qtwebview libsForQt512.full libsForQt512.qt5.qtwebengine libsForQt512.qt5.qtwebview libsForQt515.full libsForQt515.qt5.qtwebengine libsForQt515.qt5.qtwebview mellowplayer merkaartor mindforger mnemosyne nmapsi4 onionshare-gui openconnect_gnutls openconnect_head plex-media-player plm python-qt python310Packages.magicgui python310Packages.napari-npe2 python310Packages.pyqtwebengine python310Packages.pyside2 python310Packages.pyside2-tools python310Packages.tumpa python39Packages.magicgui python39Packages.napari-npe2 python39Packages.pyqtwebengine python39Packages.pyside2 python39Packages.pyside2-tools python39Packages.tumpa qsyncthingtray qutebrowser sl1-to-photon swtpm-tpm2 testssl valgrind valgrind-light vivisect webmacs

16 packages built:
cvsq gitolite hyprspace iodine nettools openconnect openconnect_openssl openconnect_unstable swtpm tinystatus unixtools.arp unixtools.ifconfig unixtools.netstat unixtools.ping unixtools.route vpnc-scripts
