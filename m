From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libuv test fail on `aarch64-linux` and `riscv64-linux`
Date: Sun, 11 Sep 2022 16:39:36 +0000
Message-ID: <190807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190807
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `nixpkgs.libuv` when system is `aarch64-linux` or `riscv64-linux` (can be tested on x86 nixos by adding `boot.binfmt.emulatedSystems = [ "aarch64-linux" "riscv64-linux" ]`)

### Build log
aarch64: https://gist.github.com/GenericNerdyUsername/9640b3df1ab98d1f8cfdb75d7fd01a87
riscv64: https://gist.github.com/GenericNerdyUsername/8f8e5f3389001315f6aae4216a9de183

### Notify maintainers
@cstrahan 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.5, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190807
