From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] modules/dolibarr: init at 15.0.3
Date: Fri, 05 Aug 2022 13:40:30 +0000
Message-ID: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
In-Reply-To: <185258@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258/commits/2f7aa11e634d64839d3f360aead8607885008ff6
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |     1 +
 .../services/web-apps/dolibarr/default.nix    |   237 +
 .../web-apps/dolibarr/preinstalled-db.sql     | 12228 ++++++++++++++++
 3 files changed, 12466 insertions(+)
 create mode 100755 nixos/modules/services/web-apps/dolibarr/default.nix
 create mode 100644 nixos/modules/services/web-apps/dolibarr/preinstalled-db.sql

[nixlore: this patch is 696043 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
diff --git a/nixos/modules/services/web-apps/dolibarr/preinstalled-db.sql b/nixos/modules/services/web-apps/dolibarr/preinstalled-db.sql

The whole patch: https://github.com/NixOS/nixpkgs/commit/2f7aa11e634d64839d3f360aead8607885008ff6.patch
