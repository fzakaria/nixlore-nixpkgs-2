From: "chitao1234" <chitao1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clash-meta
Date: Sat, 30 Sep 2023 16:02:16 +0000
Message-ID: <258220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258220
X-GitHub-Login: chitao1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nixos unstable
2. `nix-env -iA nixos.clash-meta`

### Build log

```
installing 'clash-meta-1.16.0'
these 2 derivations will be built:
  /nix/store/3aqvcx00zkq4ncqjn7pafzrj8lj6zdan-source.drv
  /nix/store/1rw3bnh2wz82n2d5r72bzacqbx2dl779-clash-meta-1.16.0.drv
building '/nix/store/3aqvcx00zkq4ncqjn7pafzrj8lj6zdan-source.drv'...

trying https://github.com/MetaCubeX/Clash.Meta/archive/v1.16.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  578k    0  578k    0     0   340k      0 --:--:--  0:00:01 --:--:--  580k
unpacking source archive /build/v1.16.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/3aqvcx00zkq4ncqjn7pafzrj8lj6zdan-source.drv':
         specified: sha256-N7uCvzKBqOWYBfY1FBS9TjuHUfoKeMJF6o4k8C3f4z4=
            got:    sha256-ORyjCYf2OPrSt/juiBk0Gf2Az4XoZipKBWWFXf8nIqE=
error: 1 dependencies of derivation '/nix/store/1rw3bnh2wz82n2d5r72bzacqbx2dl779-clash-meta-1.16.0.drv' failed to build
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@oluceps 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.11 (Tapir), 23.11pre529873.8a86b98f0ba1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258220
