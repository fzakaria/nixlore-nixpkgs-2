From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fbgrab: no PPM -> PNG conversion tool found.
Date: Mon, 13 Dec 2021 06:18:44 +0000
Message-ID: <150505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150505
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
[davidak@gaming:~]$ fbgrab testx.png
fbgrab: no PPM -> PNG conversion tool found.
Please install Netpbm or GraphicsMagick, or ImageMagick.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs.fbcat`
2. `fbgrab testx.png`

### Expected behavior
working program

### Additional context
Add any other context about the problem here.

### Notify maintainers
@matthiasbeyer

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.334139.1bd4bbd49be, nixos-hardware, nixos-unstable-22.05pre337103.581d2d6c9cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150505
