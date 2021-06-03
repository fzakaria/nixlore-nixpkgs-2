From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Emoji Selector is broken
Date: Thu, 03 Jun 2021 19:06:21 +0000
Message-ID: <118577.c854108246@nixpkgs.nixlore.dev>
In-Reply-To: <118577@nixpkgs.nixlore.dev>
References: <118577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118577#issuecomment-854108246
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command: `ibus-ui-emojier-plasma`
The package/ derivation: `plasma-desktop`
logs:
```console
$ ibus-ui-emojier-plasma 
Icon theme "breeze-dark" not found.
Icon theme "breeze" not found.
Icon theme "breeze-dark" not found.
Icon theme "breeze" not found.
qml: There's no page to replace
QQmlComponent: Component is not ready
file:///nix/store/gja20yka48mz8l9n42n9n4zyvamdll27-kirigami2-5.81.0/lib/qt-5.15.2/qml/org/kde/kirigami.2/PageRow.qml:580: Error: Error while loading page: qrc:/ui/CategoryPage.qml:100 Cannot assign to property of unknown type "QAbstractItemModel*".

qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/emojier.qml:95: ReferenceError: i18n is not defined
qrc:/ui/emojier.qml:65: ReferenceError: i18n is not defined
qrc:/ui/emojier.qml:64: TypeError: Cannot read property 'title' of undefined
qrc:/ui/emojier.qml:76: ReferenceError: i18n is not defined
qrc:/ui/emojier.qml:75: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/emojier.qml:87: ReferenceError: i18n is not defined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:42: ReferenceError: i18nd is not defined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/CategoryAction.qml:41: TypeError: Cannot read property 'title' of undefined
qrc:/ui/emojier.qml:95: ReferenceError: i18n is not defined
qrc:/ui/emojier.qml:65: ReferenceError: i18n is not defined
qrc:/ui/emojier.qml:64: TypeError: Cannot read property 'title' of undefined
qrc:/ui/emojier.qml:76: ReferenceError: i18n is not defined
qrc:/ui/emojier.qml:75: TypeError: Cannot read property 'title' of undefined
qrc:/ui/emojier.qml:87: ReferenceError: i18n is not defined
```
