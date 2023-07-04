From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Tue, 04 Jul 2023 16:23:25 +0000
Message-ID: <241518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Closes #243826, #243899
fixes packages installed by `nix profile` and `nix-env` not being added to `$NIX_PROFILES` with `nix.settings.use-xdg-base-directories = true;`
###### Things done
- [x] Tested the module

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241518
base-commit: fa9859507ba72b72f157b42da4ef0cc89a082074
