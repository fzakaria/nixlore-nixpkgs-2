From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgadmin4: 6.21 -> 7.0
Date: Mon, 17 Apr 2023 16:43:49 +0000
Message-ID: <226675.patch.39dc9a9f2cdd@nixpkgs.nixlore.dev>
In-Reply-To: <226675@nixpkgs.nixlore.dev>
References: <226675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226675/commits/39dc9a9f2cdd9473181f2bf000a8f3a033a8cd28
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_7_0.html

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../pgadmin/check-system-config-dir.patch     |   14 +-
 pkgs/tools/admin/pgadmin/default.nix          |   81 +-
 pkgs/tools/admin/pgadmin/package.json         |   37 +-
 pkgs/tools/admin/pgadmin/yarn.lock            | 1569 +++++++++--------
 pkgs/tools/admin/pgadmin/yarn.nix             | 1404 ++++++++-------
 5 files changed, 1621 insertions(+), 1484 deletions(-)

[nixlore: this patch is 281696 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/check-system-config-dir.patch b/pkgs/tools/admin/pgadmin/check-system-config-dir.patch
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/39dc9a9f2cdd9473181f2bf000a8f3a033a8cd28.patch
