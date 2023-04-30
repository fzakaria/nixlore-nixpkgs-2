From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql11JitPackages.pgroonga: 2.4.2 -> 3.0.0
Date: Sun, 30 Apr 2023 01:45:49 +0000
Message-ID: <229032.patch.40add03d258d@nixpkgs.nixlore.dev>
In-Reply-To: <229032@nixpkgs.nixlore.dev>
References: <229032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229032/commits/40add03d258dcbfd0b7256931720d89b8c482371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 0bccc1bfb7a3..23d556e416f4 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pgroonga";
-  version = "2.4.2";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-5klltU+9dz30tjE0lQfNinrVEZyT8UpK120kQ1j/yig=";
+    sha256 = "sha256-WMUtCuesMvJyLaF5CW6igbBUZzsBAWWw5eUmIJgrdyU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
