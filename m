From: "faithanalog" <faithanalog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: the installer doesnt install plasma correctly when you tell it to install plasma at least on nouveau
Date: Thu, 25 May 2023 20:29:56 +0000
Message-ID: <234065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234065
X-GitHub-Login: faithanalog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

i tried going through the NixOS installed and installing KDE plasma and then when I rebooted into my install I was dropped on a TTY with no plasma. I have a GTX 1070 and i assume it's using nouveau so that's potentially related. But the plasma-based GUI installer ISO ran just fine so it's not like plasma can't run. I think that was running under X, not wayland, which is good I don't need wayland it's fine.

### Steps To Reproduce

- be running nouveau (maybe, I don't know if this is actually just universally broken or if its just the nvidia card)
- download the plasma-based installer for NixOS from the website
- go through the installer and ask the installer to install KDE Plasma
- reboot
- TTY

### Expected behavior

Plasma, probably

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.112, NixOS, 22.11 (Raccoon), 22.11.4286.7dc71aef32e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234065
