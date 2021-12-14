From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5+XMonad option missing in login manager
Date: Tue, 14 Dec 2021 18:05:07 +0000
Message-ID: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I use unstable NixOS, Plasma (KDE) and XMonad.

When I boot up my computer and try to login, I get three options:

* Plasma (Wayland)
* none+xmonad
* Plasma (X11)

Unfortunately, it is missing the plasma5+xmonad option, which used to exist in NixOS 21.11

This means I cannot use XMonad together with Plasma, like I used to.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.xserver.desktopManager.plasma5.enable` and `services.xserver.windowManager.xmonad.enable`
2. Boot computer.
3. Look at the available options on the login screen.

### Notify maintainers

@lassulus @xaverdh @ivanbrennan

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-22.05pre338278.b0bf5f888d3, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(I am using an older version of NixOS to write this bug report)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150741
