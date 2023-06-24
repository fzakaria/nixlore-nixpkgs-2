From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome - Nixos [Newly installed software has wrong / temporary thumbnail]
Date: Sat, 24 Jun 2023 20:29:56 +0000
Message-ID: <239635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Newly installed software has wrong / temporary thumbnail

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `gnome.gnome-maps` to: 
    environment.systemPackages = with pkgs; [
        gnome.gnome-maps      
3. `sudo nixos-rebuild switch`
4. Wrong thumbnail appears in gnome activites sections also software is not visible inside gnome-shell-extensions applications menu.

### Expected behavior
After rebuild of the config new proper icon thumbnail should be present inside:
- gnome -> activites
- gnome-shell-extensions applications menu

### Screenshots
![Screenshot from 2023-06-24 22-22-23](https://github.com/NixOS/nixpkgs/assets/23100970/ae35e5e0-28e0-40ad-9559-91261bfd6be8)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[nix@nixos:~/Downloads] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.11 (Tapir), 23.11pre497285.3ae20aa58a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[nix@nixos:~/Downloads] gnome-shell --version
GNOME Shell 44.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239635
