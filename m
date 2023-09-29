From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ytui-music is not working on my end
Date: Fri, 29 Sep 2023 13:05:15 +0000
Message-ID: <258033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258033
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I did try it with `nix shell github:nixos/nixpkgs/master#ytui-music` with version `2.0.0 beta`.

This is the verbose traceback with `RUST_BACKTRACE=full` : https://dpaste.org/GjDCz

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell github:nixos/nixpkgs/master#ytui-music`
2. run `ytui_music run`

### Notify maintainers
@kashw2 (since you packaged it)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.2, NixOS, 23.11 (Tapir), 23.11.20230915.ace5093`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(i): `""`
 - nixpkgs: `/nix/store/6s86padm2iikrwhlq8nwfv0lw9d1sbvq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258033
