From: "tristanpemble" <tristanpemble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql80: failing to build on aarch64-linux
Date: Thu, 01 Sep 2022 18:51:19 +0000
Message-ID: <189333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189333
X-GitHub-Login: tristanpemble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `mysql80` on `aarch64-linux`

### Build log
https://gist.github.com/tristanpemble/4466d5e823caa3d6fcc7523b5f408b78

### Additional context
I reproduced in a VM after experiencing the same error on our CI server. here is the first hydra build where it failed: https://hydra.nixos.org/build/180810912

### Notify maintainers
@orivej 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.0-46-generic, Ubuntu, 22.04 (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189333
