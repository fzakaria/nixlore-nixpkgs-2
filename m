From: "NCLI" <NCLI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OSError: libgdal.so.32: cannot open shared object file: No such file or directory
Date: Thu, 16 Feb 2023 15:07:09 +0000
Message-ID: <216652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216652
X-GitHub-Login: NCLI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The GDAL shared object file is not properly loadable.

### Steps To Reproduce
1. Create a Python project which uses GDAL.
2. Try to run it.

### Expected behavior
GDAL should be loadable if installed.
### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.2568.c43f676c938`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(seph): `"home-manager-22.05.tar.gz, nixos"`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixpkgs-22.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216652
