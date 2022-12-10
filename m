From: "dekkzz76" <dekkzz76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice fails to evaluate on i686-linux
Date: Sat, 10 Dec 2022 07:24:06 +0000
Message-ID: <205415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205415
X-GitHub-Login: dekkzz76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build libreoffice i686 via configuration.nix

### Build log

Build fails due to referencing openjdk 16 which is marked as insecure

### Additional context

confirmed by @hexa@chaos.social 22.11 release manager on Mastodon

### Notify maintainers

michael raskin <7c6f434c@mail.ru>

### Metadata

[dekks@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"i686-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.656.52e3e80afff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205415
