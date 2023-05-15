From: "Zaplae" <Zaplae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovide couldn't be launched by a desktop launcher in sway-wm
Date: Mon, 15 May 2023 12:02:47 +0000
Message-ID: <232030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232030
X-GitHub-Login: Zaplae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See title, but it could be launched in terminal(type `neovide`), or in desktop launcher(`rofi/wofi/fuzzel`) which was opend in terminal

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `neovide` into `environment.systemPackages` (in `/etc/nixos/configuration.nix`)
2. open a launcher like `rofi/wofi/fuzzel` and type `neovide`
(Notice: the launcher should be opend by keybinding, if you oepn the launcher in terminal and type `neovide`, it could be successful )

### Expected behavior
See `neovide` launched

### Notify maintainers
@ck3d

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05pre481202.3e313808bd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(jedsek): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232030
