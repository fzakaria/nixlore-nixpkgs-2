From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ibis-framework: depend on graphviz-nox instead of graphviz
Date: Tue, 03 May 2022 09:25:30 +0000
Message-ID: <171375.patch.7bfe1e3b5294@nixpkgs.nixlore.dev>
In-Reply-To: <171375@nixpkgs.nixlore.dev>
References: <171375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171375/commits/7bfe1e3b52944e520109ca94c1df3d1f2826a128
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index cf018e8b7cc8..c5dfcc13e5c4 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -14,7 +14,7 @@
 , duckdb-engine
 , geoalchemy2
 , geopandas
-, graphviz
+, graphviz-nox
 , importlib-metadata
 , lz4
 , multipledispatch
