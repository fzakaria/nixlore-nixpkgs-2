From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plausible: 1.3.0 -> 1.4.0
Date: Thu, 28 Oct 2021 09:48:51 +0000
Message-ID: <143345.patch.3886aa3535c4@nixpkgs.nixlore.dev>
In-Reply-To: <143345@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345/commits/3886aa3535c4b936babd7f9c45bbd99b7307b204
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix   |   31 +-
 .../web-apps/plausible/ecto_sql-fix.patch     |   13 -
 pkgs/servers/web-apps/plausible/package.json  |   71 +-
 ...dency-to-be-compatible-with-ecto-3.6.patch |   26 -
 .../web-apps/plausible/tzdata-rebased.patch   |   21 -
 pkgs/servers/web-apps/plausible/yarn.lock     | 6355 ++++++-----------
 pkgs/servers/web-apps/plausible/yarn.nix      | 5072 +++++--------
 7 files changed, 3959 insertions(+), 7630 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/plausible/ecto_sql-fix.patch
 delete mode 100644 pkgs/servers/web-apps/plausible/plausible-Bump-clickhouse_ecto-dependency-to-be-compatible-with-ecto-3.6.patch
 delete mode 100644 pkgs/servers/web-apps/plausible/tzdata-rebased.patch

[nixlore: this patch is 772606 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
diff --git a/pkgs/servers/web-apps/plausible/ecto_sql-fix.patch b/pkgs/servers/web-apps/plausible/ecto_sql-fix.patch
diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
diff --git a/pkgs/servers/web-apps/plausible/plausible-Bump-clickhouse_ecto-dependency-to-be-compatible-with-ecto-3.6.patch b/pkgs/servers/web-apps/plausible/plausible-Bump-clickhouse_ecto-dependency-to-be-compatible-with-ecto-3.6.patch
diff --git a/pkgs/servers/web-apps/plausible/tzdata-rebased.patch b/pkgs/servers/web-apps/plausible/tzdata-rebased.patch
diff --git a/pkgs/servers/web-apps/plausible/yarn.lock b/pkgs/servers/web-apps/plausible/yarn.lock
diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3886aa3535c4b936babd7f9c45bbd99b7307b204.patch
