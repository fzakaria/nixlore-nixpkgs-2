From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alacritty has a blank title
Date: Sat, 24 Jul 2021 19:55:11 +0000
Message-ID: <131380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131380
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Alacritty works, but it has a blank window title.

![alacritty-no-title](https://user-images.githubusercontent.com/28705/126908548-de64bfde-71c8-4668-943e-362a2d452085.png)

### Steps To Reproduce

I'm using NixOS 21.05 with GNOME+Wayland (the defaults) and installed Alacritty with Home Manager like this:

```
home.packages = with pkgs; [
   ... alacritty ...
];
```

Alacritty works, but there is no window title, even when I launch alacritty with `alacritty --title "Alacritty"`. According to `man alacritty`, the default window title is "Alacritty".

### Expected behavior

I need there to be a title, because I use a hotkey to open Alacritty, and it detects whether it's already open by looking for a window titled "Alacritty". 

On other Linux distributions, I haven't run into this issue. (I've tried Fedora and Debian.)

### Notify maintainers
@Br1ght0ne
@mic92
@cole-h
@ma27

### Metadata
 - host os: `Linux 5.10.50, NixOS, 21.05.1590.63ee5cd99a2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(jay): `"home-manager, nixpkgs-21.11pre303315.16105403bdd"`
 - nixpkgs: `/home/jay/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131380
