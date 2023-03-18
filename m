From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unigine-superposition: fails to load QtQuick
Date: Sat, 18 Mar 2023 10:44:24 +0000
Message-ID: <221817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221817
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
unigine-superposition fails to load QtQuick and does not open

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run Superposition

### Expected behavior
Superposition opens

### Logs
```
[:~] 2m20s 130 % Superposition
QQmlApplicationEngine failed to load component
qrc:/gui/main.qml:3 plugin cannot be loaded for module "QtQuick": Plugin verification data mismatch in '/nix/store/bwx9aqv2cyz54pz6gbja6avn0y7k90bc-qtdeclarative-5.15.7-bin/lib/qt-5.15.7/qml/QtQuick.2/libqtquick2plugin.so'
```
### Notify maintainers

@barinov274

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3184.9b8e5abb183`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221817
