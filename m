From: "camtauxe" <camtauxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firefox-unwrapped-111.0.1
Date: Tue, 21 Mar 2023 20:32:21 +0000
Message-ID: <222417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222417
X-GitHub-Login: camtauxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build *firefox-unwrapped* from master branch
```
nix build 'github:NixOS/nixpkgs#firefox-unwrapped'
```

### Build log

```
error: hash mismatch in fixed-output derivation '/nix/store/2yljlnmgw23cxlbiqs9g7vahxl1iaqs3-firefox-111.0.1.source.tar.xz.drv':
         specified: sha512-59JIuEXLUk78KIGOCgytBrpaysMCGYhhkbcCthMUOI0QoWkMbXBLCnDSvCxLHwTtAjUNy53OnFZQPSrzuu/k0w==
            got:    sha512-sWyTmaGcsd4thloCPVT75xwjo2PqTTbNWPQfZPetBLwbnYqESJQ0F1FuFzN+DuKv03DCmnK1GwlHFh9P+raTXw==
error: 1 dependencies of derivation '/nix/store/fa311n83vy5h9chsnv6x43j2691l1wqx-firefox-unwrapped-111.0.1.drv' failed to build
```

### Notify maintainers

@lovesegfault
@mweinelt 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.20230307.b511e78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222417
