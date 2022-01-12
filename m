From: "florian on nixos (Florian Brandes)" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgadmin4: init at 6.3
Date: Wed, 12 Jan 2022 13:59:48 +0000
Message-ID: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
In-Reply-To: <154764@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764/commits/0dda2d3888eb8726dcdd891f34cbc64db8d1c85a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/tests/all-tests.nix             |     1 +
 nixos/tests/pgadmin4.nix              |   142 +
 pkgs/tools/admin/pgadmin/default.nix  |   158 +
 pkgs/tools/admin/pgadmin/package.json |   191 +
 pkgs/tools/admin/pgadmin/yarn.lock    |  9795 ++++++++++++++++++++++
 pkgs/tools/admin/pgadmin/yarn.nix     | 10709 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |     4 +-
 7 files changed, 20999 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/pgadmin4.nix
 create mode 100644 pkgs/tools/admin/pgadmin/default.nix
 create mode 100644 pkgs/tools/admin/pgadmin/package.json
 create mode 100644 pkgs/tools/admin/pgadmin/yarn.lock
 create mode 100644 pkgs/tools/admin/pgadmin/yarn.nix

[nixlore: this patch is 893716 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0dda2d3888eb8726dcdd891f34cbc64db8d1c85a.patch
