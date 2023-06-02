From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/darwin-builder Update documentation
Date: Fri, 02 Jun 2023 11:21:37 +0000
Message-ID: <235570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235570
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
nixos/darwin-builder Update documentation
    
Fix example darwin-builder flake in docs throwing both null and not null error on `system.nixos.revision` as reported in https://github.com/NixOS/nixpkgs/issues/229542.

Built and executed on an `aarch64-darwin` machine with `darwin-rebuild build --flake .#machine1` and `darwin-rebuild switch --flake .#machine1`.

###### Things done


- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235570
base-commit: e3fb99b926f092da1e782bd4635ca00c1dc15f93
