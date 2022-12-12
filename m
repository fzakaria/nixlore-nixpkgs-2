From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.autopep8: test failure
Date: Mon, 12 Dec 2022 11:09:58 +0000
Message-ID: <205764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205764
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch to the `master` or `nixpkgs-unstable` branch.
2. `nix build .#python310Packages.autopep8`

### Build log
https://gist.github.com/azahi/240ba067a714f8c91b60c213be7e478e
https://hydra.nixos.org/build/201651606

### Additional context
Possibly related to #202425. Marking `doCheck = false` allows the build to pass.

### Notify maintainers
@bjornfor @SFrijters

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20221212.ffca9ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/store/kd83mlwxgj1w1a2r0rm2mn6ncylwgyf9-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205764
