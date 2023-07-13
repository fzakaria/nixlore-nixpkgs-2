From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre - invalid style override 'kvantum'
Date: Thu, 13 Jul 2023 19:33:04 +0000
Message-ID: <243329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243329
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calibre won't use kvantum for theming. Upon launch it gives the error
```
QApplication: invalid style override 'kvantum' passed, ignoring it.
	Available styles: Windows, Fusion
```
### Steps To Reproduce
Steps to reproduce the behavior:
With  
```
qt6Packages.qtstyleplugin-kvantum ( I also have libsForQt5.qtstyleplugin-kvantum, if it matters)
calibre
```
installed, run calibre with `QT_STYLE_OVERRIDE=kvantum calibre` 
### Expected behavior
calibre to use kvantum for theming

### Notify maintainers

Calibre: @pSub  @AndersonTorres 
Kvantum: @romildo @Scrumplex 

### Metadata

```console
shaun@natrix ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230711.f240619`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6w0n7ivwnbvfh32xw3cb0yrvdw3l4q89-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243329
