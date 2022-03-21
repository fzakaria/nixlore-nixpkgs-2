From: "Keyboard-Crasher" <Keyboard-Crasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unityhub doesn't start on Arch Linux.
Date: Mon, 21 Mar 2022 20:13:38 +0000
Message-ID: <165164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165164
X-GitHub-Login: Keyboard-Crasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unityhub doesn't start.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ nix-env -iA nixpkgs.unityhub
...
$ unityhub
Gtk-Message: 21:57:14.714: Failed to load module "canberra-gtk-module"
Gtk-Message: 21:57:14.714: Failed to load module "canberra-gtk-module"
Fontconfig warning: "/usr/share/fontconfig/conf.avail/05-reset-dirs-sample.conf", line 6: unknown element "reset-dirs"
Checking for update
Found version 2.4.6 (url: UnityHub.AppImage)
Downloading update from UnityHub.AppImage
updater cache dir: /home/user/.cache/unityhub-updater
```

### Expected behavior
Unityhub is expected to start.

### Additional context
The messages printed to console after `$ unityhub` seem to be unrelated and the exit code is 133.

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(user): `"nixgl, nixpkgs"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165164
