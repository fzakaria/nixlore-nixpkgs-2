From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensons: no desktop icons
Date: Thu, 13 Jan 2022 22:10:06 +0000
Message-ID: <154944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154944
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
No GNOME Shell Extension can enable desktop icons.

### Steps To Reproduce
1. Install [`gnomeExtensons.desktop-icons-neo`](https://extensions.gnome.org/extension/4337/desktop-icons-neo/) and  [`gnomeExtensons.desktop-icons-ng-ding`](https://extensions.gnome.org/extension/2087/desktop-icons-ng-ding/).
2. Try to enable desktop icons.

### Expected behavior
Should be able to enable desktop icons in GNOME Shell, one way or another.

### Additional context
About the time of NixOS 20.03, i was still able to have desktop icons using some old version of [Desktop Icons](https://extensions.gnome.org/extension/1465/desktop-icons/) extension.

### Notify maintainers
@piegamesde

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.11.335130.386234e2a61"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154944
