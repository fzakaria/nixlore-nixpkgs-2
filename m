From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtscreen: fix qt error
Date: Sat, 17 Oct 2020 19:40:14 +0000
Message-ID: <100868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100868
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should fix https://github.com/NixOS/nixpkgs/issues/84511
well this at least fixes the qt errors during startup, sadly now it throws this error when trying to start the interface:
```
QSystemTrayIcon::setVisible: No Icon set
file:///nix/store/k1srawz1rd0sk9582r4j3j7a92sjf3gd-virtscreen-0.3.1/lib/python3.8/site-packages/virtscreen/assets/AppWindow.qml:59:13: Type Label unavailable
file:///nix/store/hxrpj8j78819sxg3n1zrv91pai0lc8kk-qtquickcontrols2-5.14.2-bin/lib/qt-5.14.2/qml/QtQuick/Controls.2/Material/qmldir: plugin cannot be loaded for module ".nix.store.hxrpj8j78819sxg3n1zrv91pai0lc8kk-qtquickcontrols2-5.14.2-bin.lib.qt-5.14.2.qml.QtQuick.Controls.Material": Module namespace 'QtQuick.Controls.Material' does not match import URI '.nix.store.hxrpj8j78819sxg3n1zrv91pai0lc8kk-qtquickcontrols2-5.14.2-bin.lib.qt-5.14.2.qml.QtQuick.Controls.Material'
qml: Loader Status Changed. 3
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100868
base-commit: 138b419901be03e64dfdf7f718f3701653480255
