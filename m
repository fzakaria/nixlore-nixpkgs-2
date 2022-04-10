From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mauikit index-fm: Missing icons
Date: Sun, 10 Apr 2022 06:59:55 +0000
Message-ID: <168102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168102
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run the Mauikit app `index-fm` it does start but missing app icons

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p index-fm --run index`

### Expected behavior
Program should run with appropriate icons

### Screenshots
![image](https://user-images.githubusercontent.com/757752/162606368-f0eb9c42-98a5-4c27-9d62-5643e5002eac.png)

### Additional context
```
CREATING INSTANCE OF MAUI APP
QCommandLineParser: option not defined: "author"
QCommandLineParser: option not defined: "license"
QCommandLineParser: option not defined: "desktopfile"
kf.kirigami: Warning: Theme implementations should use Kirigami.BasicThemeDefinition for its root item
QFileSystemWatcher::addPaths: list is empty
kf.kirigami: Failed to find a Kirigami platform plugin
Setting PlacesList model (QVariant(int, 13), QVariant(int, 1), QVariant(int, 3), QVariant(int, 2))
QQmlComponent: Created graphical object was not placed in the graphics scene.
REGISTER APP "index" "org.maui.index" ""
Creating new TAGGINGDB instance
qrc:/mauikit/filebrowsing/FileBrowser.qml:1128: TypeError: Cannot call method 'forceActiveFocus' of null
QQmlComponent: Created graphical object was not placed in the graphics scene.
PATHTYPE FOR URL FMList::PLACES_PATH "file:///home/onny" () FMList(0x2545780)
Getting async path contents
GETTING PATH CONTENT QUrl("file:///home/onny")
qrc:/widgets/views/Terminal.qml:9:1: Type Maui.Terminal unavailable
qrc:/maui/kit/Terminal.qml:2:1: module "QMLTermWidget" is not installed
Setting PlacesList model (QVariant(int, 13), QVariant(int, 1), QVariant(int, 3), QVariant(int, 2))
DEVICE "/org/freedesktop/UDisks2/block_devices/sda2"
Setting PlacesList model (QVariant(int, 13), QVariant(int, 1), QVariant(int, 3), QVariant(int, 2))
DEVICE "/org/freedesktop/UDisks2/block_devices/sda2"
DEVICE "/org/freedesktop/UDisks2/block_devices/dm_2d0"
Setting PlacesList model (QVariant(int, 13), QVariant(int, 1), QVariant(int, 3), QVariant(int, 2))
DEVICE "/org/freedesktop/UDisks2/block_devices/sda2"
DEVICE "/org/freedesktop/UDisks2/block_devices/dm_2d0"
qrc:/maui/kit/Dialog.qml:289:13: QML ScrollView: Binding loop detected for property "contentHeight"
qrc:/widgets/views/FileMenu.qml:41:5: QML MenuItemActionRow: Binding loop detected for property "implicitHeight"
MORE ITEMS WERE ADDED
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
PATH CONTENT READY QUrl("file:///home/onny")
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/maui/kit/ListBrowserDelegate.qml:213:9: QML ListItemTemplate: Binding loop detected for property "implicitWidth"
qrc:/widgets/views/FileMenu.qml:130:5: QML MenuItemActionRow: Binding loop detected for property "implicitHeight"
Setting PlacesList model ()
Setting PlacesList model ()
Setting PlacesList model ()
Setting PlacesList model (QVariant(int, 12), QVariant(int, 0))
qrc:/main.qml:585:25: QML MenuItemActionRow: Binding loop detected for property "implicitHeight"
qrc:/maui/kit/ToolBar.qml:283:17: QML ScrollView: Binding loop detected for property "contentWidth"
qrc:/main.qml:317:21: QML MenuItemActionRow: Binding loop detected for property "implicitHeight"
qrc:/mauikit/filebrowsing/private/BrowserView.qml:191: TypeError: Cannot read property 'length' of undefined
qrc:/maui/kit/SelectionBar.qml:41: TypeError: Cannot read property 
```

### Notify maintainers
@dotlambda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.109, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.336867.c86185d20d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168102
