From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: colima
Date: Wed, 15 Mar 2023 21:55:27 +0000
Message-ID: <221378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221378
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build colima on darwin or aarch64-linux

### Build log

https://hydra.nixos.org/build/212378003/log
https://hydra.nixos.org/build/212051803/log

### Additional context

Seems to still build successfully on x86_64-linux (https://hydra.nixos.org/build/212049981/log).

### Notify maintainers

@aaschmid @tricktron 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nixpkgs"`
 - channels(mhelton): `"home-manager"`
 - nixpkgs: `/nix/store/rmw0kq593g38kj9dwpg5ka81bbskh9dm-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221378
