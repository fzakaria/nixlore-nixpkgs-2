From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zstd: building contrib fails on riscv64 hardware
Date: Thu, 19 May 2022 09:41:27 +0000
Message-ID: <173594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173594
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build ``zstd`` on riscv64 hardware (not sure if QEMU applies)

### Build log
https://gist.github.com/Madouura/a3fd7780a069d6def34a0e57469fe095

### Additional context
#168826
https://github.com/facebook/zstd/issues/3134

### Notify maintainers

@orivej

### Metadata
 - system: `"riscv64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(nixos): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173594
