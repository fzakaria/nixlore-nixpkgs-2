From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nlohmann_json: unicode4 test fails consistently on RISC-V hardware
Date: Thu, 14 Jul 2022 06:30:44 +0000
Message-ID: <181441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181441
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build ``nlohmann_json`` on riscv64 hardware

### Build log
https://gist.github.com/Madouura/edf2ac1b06bf6e63507b9dc9bb338064

### Additional context
#168826
https://github.com/nlohmann/json/issues/3579

### Notify maintainers

N/A?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/181441
