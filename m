From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 0.7.3 -> 0.8.0
Date: Wed, 04 May 2022 11:05:48 +0000
Message-ID: <171328.c1117183953@nixpkgs.nixlore.dev>
In-Reply-To: <171328@nixpkgs.nixlore.dev>
References: <171328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171328#issuecomment-1117183953
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus I don't have any problem when using, though it has error message when open form terminal:
```
unknown() : qrc:/qml/main.qml:148:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }

unknown() : qrc:/qml/HProgressBar.qml:209:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }

unknown() : qrc:/qml/MpvVideo.qml:312:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }

unknown() : qrc:/qml/Menus/AudioMenu.qml:34:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }

unknown() : qrc:/qml/Menus/AudioMenu.qml:34:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }

Cannot load libcuda.so.1
unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : qrc:/qml/HProgressBar.qml:177:9: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/izy6p14ja697kf9r9himsjr80bk2wsmm-qqc2-desktop-style-5.93.0-bin/lib/qt-5.15.3/qml/QtQuick/Controls.2/org.kde.desktop/Menu.qml:32:15: QML MenuItem: Binding loop detected for property "implicitWidth"

unknown() : file:///nix/store/xla2811i11mf0k21cci65x7vch1cw0qm-kirigami2-5.93.0/lib/qt-5.15.3/qml/org/kde/kirigami.2/AbstractApplicationWindow.qml:270:5: QML Binding: Not restoring previous value because restoreMode has not been set.
This behavior is deprecated.
You have to import QtQml 2.15 after any QtQuick imports and set
the restoreMode of the binding to fix this warning.
In Qt < 6.0 the default is Binding.RestoreBinding.
In Qt >= 6.0 the default is Binding.RestoreBindingOrValue.


unknown() : file:///nix/store/xla2811i11mf0k21cci65x7vch1cw0qm-kirigami2-5.93.0/lib/qt-5.15.3/qml/org/kde/kirigami.2/AbstractApplicationWindow.qml:276:5: QML Binding: Not restoring previous value because restoreMode has not been set.
This behavior is deprecated.
You have to import QtQml 2.15 after any QtQuick imports and set
the restoreMode of the binding to fix this warning.
In Qt < 6.0 the default is Binding.RestoreBinding.
In Qt >= 6.0 the default is Binding.RestoreBindingOrValue.


[1]    60155 segmentation fault (core dumped)  haruna
```
Also i tested your commit, it works well.
Seems it still has many things to do, but i am not good at QT packaging, so close this PR.
