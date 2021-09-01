From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam Controller stops working when Steam starts?
Date: Wed, 01 Sep 2021 19:29:12 +0000
Message-ID: <136409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136409
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I boot the steam controller is working fine (mouse moves around and I can click stuff).
However, once I start Steam it stops working correctly.
It looks like the Steam Controller creates a second invisible mouse pointer, I can see buttons being highlighted and I can still click them with the controller.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start your PC without starting Steam
2. Controller works fine
3. Start Steam
4. The controller no-longer moves the mouse, but now moves an invisible secondary mouse pointer.

### Expected behavior

The controller continues to move the main mouse pointer.

### Additional context

I'm using NixOS 21.05 with Gnome 40.

I have the following in my configuration.nix to enable steam and the controller:
```
  programs.steam.enable = true;
  hardware.steam-hardware.enable = true; # for the steam controller
```
### Notify maintainers

@cdepillabout

@nyanloutre

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.05.2734.74d017edb67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2734.74d017edb67, nixos-unstable-21.11pre312125.21c937f8cb1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136409
