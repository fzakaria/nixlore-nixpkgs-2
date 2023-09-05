From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: burpsuite - Failed to load module "canberra-gtk-module" and bump version to 2023.10
Date: Tue, 05 Sep 2023 21:40:14 +0000
Message-ID: <253521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253521
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to run `nix-shell -p burpsuite` and, after the installation, on the shell, when I run `burpsuite`, I get:
```
Sep 05, 2023 11:17:06 PM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.
Gtk-Message: 21:17:06.882: Failed to load module "canberra-gtk-module"
Gtk-Message: 21:17:06.883: Failed to load module "canberra-gtk-module"
Could not start Burp: java.lang.Error: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel
```
Furthermore, please bump version to 2023.10.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p burpsuite`
2. `burpsuite`

### Expected behavior
Burpsuite running correctly.

### Notify maintainers
@bennofs @stepech

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12-zen1-1-zen, Athena OS, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/athena/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253521
