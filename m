From: "zoof" <zoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntopng broken
Date: Thu, 23 Dec 2021 14:29:23 +0000
Message-ID: <151887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151887
X-GitHub-Login: zoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ntopng` throws error:
```
[src/Ntop.cpp:194] ERROR: Invalid directory /var/lib/ntopng specified
```

### Steps to reproduce

Try to run `ntopng`.



## Technical details

```
nix-shell -p nix-info --run "nix-info -m
> "
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(username): `"home-manager"`
 - channels(root): `"nixos-21.11.334639.9ab7d12287c, home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151887
