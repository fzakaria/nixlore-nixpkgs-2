From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] Fix deep evaluation
Date: Tue, 08 Feb 2022 19:02:18 +0000
Message-ID: <158688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158688
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/158623 's second little sister.

Notably this removes `haskellPackages` from `packages-config.nix`, see https://github.com/NixOS/nixpkgs/pull/158656#issuecomment-1032949297

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158688
base-commit: 0fd9ee1aa36ce865ad273f4f07fdc093adeb5c00
