From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin: 6.10 -> 6.11
Date: Sun, 03 Jul 2022 11:12:46 +0000
Message-ID: <179994.patch.3aa303469eae@nixpkgs.nixlore.dev>
In-Reply-To: <179994@nixpkgs.nixlore.dev>
References: <179994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179994/commits/3aa303469eaed70bec10168b7f7bf61e05842094
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skip failing test caused by postgresql update

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/tests/pgadmin4.nix              |   18 +-
 pkgs/tools/admin/pgadmin/default.nix  |   28 +-
 pkgs/tools/admin/pgadmin/package.json |   17 +-
 pkgs/tools/admin/pgadmin/yarn.lock    | 2446 +++++++++----------------
 pkgs/tools/admin/pgadmin/yarn.nix     | 2268 +++++++----------------
 5 files changed, 1554 insertions(+), 3223 deletions(-)

[nixlore: this patch is 370009 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3aa303469eaed70bec10168b7f7bf61e05842094.patch
