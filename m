From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-kde missing QML-based dependencies
Date: Fri, 22 Jul 2022 20:53:42 +0000
Message-ID: <182505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182505
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some QML-based dependencies aren't specified in the wrapper it seems, I'm getting the following error in non-Plasma environment (so I don't have Plasma-related packages installed globally mostly) when using the app chooser (open with) functionality:
```
QQmlApplicationEngine failed to load component
qrc:/AppChooserDialog.qml:14:1: module "org.kde.plasma.workspace.dialogs" is not installed
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install xdg-desktop-portal-kde in non-Plasma environment
2. Let any application request the app chooser dialog (e.g. open with functionality in Telegram)

### Expected behavior
Wrapper has all required QML dependencies in the QML import path

### Notify maintainers
@ttuegel @nyanloutre

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12-zen1, NixOS, 22.11 (Raccoon), 22.11.20220721.a65b5b3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/etc/static/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182505
