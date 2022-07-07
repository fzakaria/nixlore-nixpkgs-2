From: "pxp9" <pxp9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not Uninstall Gnome-Tour
Date: Thu, 07 Jul 2022 11:38:06 +0000
Message-ID: <180503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180503
X-GitHub-Login: pxp9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Just install Nixos enabling Gnome
```nix
services.xserver.desktopManager.gnome.enable = true;
```
### Expected behavior
An option to Exclude Gnome-Tour package or to exclude some Gnome-shell packages

### Additional context
I would like to exclude some useless Gnome-shell packages that if i exclude them will not break my whole system.
You can not exclude packages from Gnome-shell with this option [environment.gnome.excludePackages](https://search.nixos.org/options?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=excludePackages)
and this
```nix 
services.gnome.core-shell.enable = false ;
```
not work because is required by this
```nix 
services.xserver.desktopManager.gnome.enable = true;
```
### Notify maintainers
@bobby285271

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180503
