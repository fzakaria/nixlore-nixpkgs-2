From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-Builder crashes while trying to run project
Date: Sun, 05 Mar 2023 11:00:37 +0000
Message-ID: <219669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219669
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Gnome-Crashes when trying to run a Python GTK4 project

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an example project with Python and GTK4
2. SDKs are already installed
3. Build went fine
4. Try to run project, Gnome-Builder crashes

### Expected behavior
Project should build and run

### Additional context
Error in terminal log
```
GLib-GIO[ 356849]:    ERROR: Settings schema 'org.gtk.Settings.Debug' is not installed
fish: Job 1, 'gnome-builder' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

### Notify maintainers
@jtojnar @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230301.a08d697`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - channels(onny): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219669
