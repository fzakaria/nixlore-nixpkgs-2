From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Superposition fails to launch
Date: Sun, 25 Jun 2023 15:11:36 +0000
Message-ID: <239767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239767
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launcher fails to open with the following message printed to the terminal:

```console
QQmlApplicationEngine failed to load component
qrc:/gui/main.qml:3 plugin cannot be loaded for module "QtQuick": Plugin verification data mismatch in '/nix/store/wi1rgxlwa1zd9svrabmcgv87c5wzpiar-qtdeclarative-5.15.9-bin/lib/qt-5.15.9/qml/QtQuick.2/libqtquick2plugin.so'
```

### Notify maintainers

@barinov274 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.8, NixOS, 23.11 (Tapir), 23.11pre495256.04af42f3b31`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(yaniel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239767
