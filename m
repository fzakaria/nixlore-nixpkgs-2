From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Thu, 14 Apr 2022 16:05:57 +0000
Message-ID: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since the webkitgtk update in #167920, Evolution is broken. The window for composing emails is not showing any content anymore:

Reverting #167920 fixes the issue for me. Unfortunately, this was a security update. Now the problem is that either Evolution is insecure or non-functional...

There is an upstream issue [here](https://gitlab.gnome.org/GNOME/evolution/-/issues/1869).

### Steps To Reproduce
Steps to reproduce the behavior:

1. Open evolution and try to compose an email

### Expected behavior

Composing an email in Evolution works.

### Screenshots

https://user-images.githubusercontent.com/37907/163428507-a1a745ae-751f-43e5-8a8a-1667f0ae2c5d.mp4

### Additional context

Upstream issue: https://gitlab.gnome.org/GNOME/evolution/-/issues/1869

### Notify maintainers

@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.337040.a62ce97f92b, nixos-hardware, nixos-unstable-22.05pre369117.ff9efb0724d, tuxedo"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168645
