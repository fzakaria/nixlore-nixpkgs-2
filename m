From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HiDPI support in Steam
Date: Fri, 13 Aug 2021 07:40:38 +0000
Message-ID: <133715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133715
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It would be good if Steam automatically would take into account either the `hardware.video.hidpi.enable` or `services.xserver.dpi` setting to scale the UI, or if there was a separate setting to scale it. The default UI on a 13 inch 4k screen is pretty much impossible to read.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Acquire a HiDPI monitor
2. Install GNOME, Wayland and Steam
3. Run Steam in GNOME/Wayland

### Expected behavior

The text should be similar in size to the default GNOME UI text

### Screenshots
Compare the window decoration to the Steam menu:

![Screenshot from 2021-08-13 19-38-10](https://user-images.githubusercontent.com/168301/129321781-3d74aadb-c71b-4634-b006-a6f8f8dd00b1.png)

### Metadata 

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2001.d4590d21006 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2455.ad6e733d633"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133715
