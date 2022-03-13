From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.nautilus: No thumbnails for heic/heif files
Date: Sun, 13 Mar 2022 16:57:38 +0000
Message-ID: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gnome nautilus does not generate thumbnails for heic/heif files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure thumbnails are enabled in preferences
2. Open a folder containing heic files

### Screenshots
![image](https://user-images.githubusercontent.com/1482768/158070247-48286b05-0c95-4594-95dc-883c1c34f5b7.png)

### Notify maintainers
@hedning 
@jtojnar 
@dasj19 
@maxeaubrey 

### Metadata
```console
 asbachb@nixos-t14s  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(asbachb): `""`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164021
