From: "MetalArend" <MetalArend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SmartGit is not starting, crashes with error "Could not create transient scope for PID"
Date: Tue, 09 Aug 2022 19:58:23 +0000
Message-ID: <185830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185830
X-GitHub-Login: MetalArend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to launch SmartGit ends with the following error in `journalctl -f`:

> nixos .gnome-shell-wr[18136]: Could not create transient scope for PID 22233: GDBus.Error:org.freedesktop.DBus.Error.UnixProcessIdUnknown: Process with ID 22233 does not exist.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install smartgithg with home-manager
2. Try to start smartgithg

### Expected behavior
SmartGit coming to life in a new window

### Notify maintainers
@jraygauthier @MinerSebas 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev
copying path '/nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2322.92fe622fdfe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(mammi): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185830
