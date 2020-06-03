From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ktouch graphical glitches
Date: Wed, 03 Jun 2020 19:16:23 +0000
Message-ID: <89430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89430
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
ktouch has graphical glitches. at least on my system

can you reproduce it?

terminal output:

```
(ktouch:27904): dbind-WARNING **: 21:09:19.541: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-JTQXBdtPJW: Connection refused
qCoreApp Application(0x7ffe10c6e0f0)
Fetched layout groups from X server: 	layouts: ("de", "us") 	variants: ("", "")
Fetched layout groups from X server: 	layouts: ("de", "us") 	variants: ("", "")
qrc:/ktouch/qml/main.qml:129:9: QML HomeScreen: Binding loop detected for property "activeKeyboardLayoutName"
Fetched layout groups from X server: 	layouts: ("de", "us") 	variants: ("", "")
Fetched layout groups from X server: 	layouts: ("de", "us") 	variants: ("", "")
qrc:/ktouch/qml/keyboard/KeyItem.qml:235: TypeError: Cannot read property 'width' of null
qrc:/ktouch/qml/keyboard/KeyItem.qml:237: TypeError: Cannot read property 'width' of null
qrc:/ktouch/qml/keyboard/KeyLabel.qml:63: TypeError: Type error
qrc:/ktouch/qml/keyboard/KeyLabel.qml:63: TypeError: Type error
qrc:/ktouch/qml/keyboard/KeyLabel.qml:63: TypeError: Type error
qrc:/ktouch/qml/keyboard/KeyLabel.qml:63: TypeError: Type error
qrc:/ktouch/qml/keyboard/KeyItem.qml:204: TypeError: Cannot read property 'height' of null
qrc:/ktouch/qml/homescreen/CourseSelector.qml:69: TypeError: Type error
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix run nixpkgs.ktouch -c ktouch`

**Expected behavior**
no graphical glitches

**Screenshots**
![Screenshot from 2020-06-03 21-10-18](https://user-images.githubusercontent.com/91113/83678905-ca164000-a5de-11ea-9549-a4a483237160.png)


**Additional context**
my desktop is pantheon

**Notify maintainers**
@schmittlauch

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.14, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager-20.03, nixos-20.03.1950.48723f48ab9, nixos-hardware, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ktouch
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89430
