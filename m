From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard backlight OSD on gnome is not showing up
Date: Fri, 06 Jan 2023 13:35:23 +0000
Message-ID: <209309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209309
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have lenovo thinkpad e14. The OSD (the notification on the screen that represent current keyboard brightness level) of the brightness is not showing up on Gnome. I tested Gnome on Opensuse, Fedora and ubuntu all show the OSD.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install gnome
2. press the keyboard to change the keyboard brightness.
3. nothing shown up

### Expected behavior
The OSD should be shown up.

### Screenshots
Same like these but for keyboard brightness
![image](https://www.phoronix.net/image.php?id=2022&image=gnome_42_osd)

### Notify maintainers
@jtojnar 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1421.e9ade2c8240`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209309
