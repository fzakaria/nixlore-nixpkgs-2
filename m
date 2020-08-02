From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Sun, 02 Aug 2020 14:19:26 +0000
Message-ID: <93956.c667679871@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-667679871
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My log doesn't show anything with qtbase-5.12.7. I posted the log in my second comment!

My wrapper has:

```
[nix-shell:~]$ cat $(which cq-editor)
#! /nix/store/c4wxsn4jays9j31y5z9f83nr2cp7l4pa-bash-4.4-p23/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/bbik3kdfb5chyxsam71i4cf16jk8r4ws-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/hwhi3dbhnymipg9jmnamg4vl4hf0ryin-qtsvg-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/3mdrhyarpy1bnxfzawqvpdqqpn0n662p-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/3mdrhyarpy1bnxfzawqvpdqqpn0n662p-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/wlixawhwlc0mw80zb02mm10jnglkdf9d-qtquickcontrols-5.12.7/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/zj42zkhghi586hmbpsi665wn0cpl4p4q-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/zj42zkhghi586hmbpsi665wn0cpl4p4q-qtwayland-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
exec -a "$0" "/nix/store/63j7sl08acw8kjpc805vhwqr4w5r029r-cq-editor-0.1.1/bin/.cq-editor-wrapped_"  "$@"
```

I have different hashes but not sure if that indicates something is wrong...
