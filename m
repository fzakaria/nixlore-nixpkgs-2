From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build `gnome-books-40.0` fails
Date: Fri, 02 Sep 2022 09:07:20 +0000
Message-ID: <189416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189416
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `gnome-books-40.0`

### Build log
```
error: Package ‘gnome-books-40.0’ in /nix/store/p5jayhh78vbq7kpw6p3m1s61g365zwam-nixos/nixos/pkgs/desktops/gnome/apps/gnome-books/default.nix:93 is marked as broken, refusing to evaluate.
```
### Notify maintainers

@bobby285271 @hedning

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 22.11 (Raccoon), 22.11pre402826.963d27a0767`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(miki): `""`
 - channels(root): `"android-nixpkgs, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189416
