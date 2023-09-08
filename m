From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Control Center crashes when opening Mouse section
Date: Fri, 08 Sep 2023 01:22:48 +0000
Message-ID: <253928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253928
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GNOME Control Center crashes when opening Mouse section

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#gnome.gnome-control-center`
2. Select “Mouse & Touchpad”

Crash repeats after repeated invocation. Can be fixed by removing `/org/gnome/control-center/last-panel` dconf entry.

### Expected behavior
No crash

### Screenshots
[Screencast from 2023-09-08 03-16-13.webm](https://github.com/NixOS/nixpkgs/assets/48802534/20b691cd-5b54-419a-9e92-4aaf7b31182b)

### Additional context
I believe it is not related but I had previously experimented with a NixOS config in which some of the dependencies of GNOEM Control Center were overridden by `system.replaceRuntimeDependencies`.

If it aids in reproducing, my NixOS configuration can be found at https://github.com/schuelermine/configuration

### Notify maintainers

@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0, NixOS, 23.11 (Tapir), 23.11.20230902.e569908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wl5m5xfayd69ycyspzyd4rilfgl6wmh0-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253928
