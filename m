From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.seaborn
Date: Wed, 09 Aug 2023 19:30:05 +0000
Message-ID: <248181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248181
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Checkout `nixpkgs` on commit `nixos-unstable 41c7605718399dcfa53dd7083793b6ae3bc969ff`
2. In the repository, run `nix build .#python3Packages.seaborn`
3. The test fails (see attached log)
[seaborn.log](https://github.com/NixOS/nixpkgs/files/12306240/seaborn.log)

### Notify maintainers
@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248181
