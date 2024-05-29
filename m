From: "Redrield" <Redrield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superposition fails to launch
Date: Wed, 29 May 2024 22:48:49 +0000
Message-ID: <239767.c2138379663@nixpkgs.nixlore.dev>
In-Reply-To: <239767@nixpkgs.nixlore.dev>
References: <239767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239767#issuecomment-2138379663
X-GitHub-Login: Redrield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue myself.

```
QQmlApplicationEngine failed to load component
qrc:/gui/main.qml:3 plugin cannot be loaded for module "QtQuick": Plugin verification data mismatch in '/nix/store/3mwz2r71kzjan2qgq7qmdpngl7m98z7v-qtdeclarative-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick.2/libqtquick2plugin.so'
```

```
~ took 1m24s ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 23.11 (Tapir), 23.11.20240525.9d29cd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Should probably reopen this?
