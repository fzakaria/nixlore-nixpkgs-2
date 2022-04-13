From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK3 ignore theme change using gsettings
Date: Wed, 13 Apr 2022 13:01:21 +0000
Message-ID: <168485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168485
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Im running sway WM from 21.11 channel, when I change theme using `gsettings` CLI tool I expect GTK3 on-fly changing theme. Test GTK4 using `gtk4-demo` and works well.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch `gtk3-demo` and `gtk4-demo` (ie: `nix-shell -p gtk4.dev --run gtk4-demo`)
2. Run `gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark`

### Expected behavior
Both GTK3 and GTK4 apps change their theme.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11beta333771.8e6b3914626, unstable-21.11pre299378.db6e089456c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168485
