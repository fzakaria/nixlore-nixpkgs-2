From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: User dbus service symlinked to nonexistent file
Date: Fri, 24 Dec 2021 07:04:42 +0000
Message-ID: <151974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151974
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pipewire` and `dunst` have suddenly stopped working on my sway setup. I've determined that my user `dbus.service` has gone missing, and the missing service seems to have disrupted `pipewire.socket` from triggering and `dunst.service` from starting. 

### Steps To Reproduce

Steps to reproduce the behavior: Honestly, I don't know, but I am using `nixos-unstable` with flakes. See my system configuration(s) below. 

### Expected behavior

User's `dbus.service` should be present, working, and should make services depending on it run. 

### Additional context

Logs over at nix-community/home-manager#2584

[My system config](https://codeberg.org/harrisonthorne/nixos-config)

[My home-manager config](https://codeberg.org/harrisonthorne/dotfiles)

### Notify maintainers

@rycee @domenkozar 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211126_55275fc`
 - channels(root): `"nixos-21.11pre304061.dd14e5d78e9"`
 - channels(harrison): `"home-manager, nixos-21.11pre332033.715f6341195, nixpkgs-21.11pre332093.7fad01d9d5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151974
