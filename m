From: "HariAmoor-professional" <professional@hariamoor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] update version constraint
Date: Thu, 01 Jun 2023 19:19:50 +0000
Message-ID: <235441.patch.184a55e674dd@nixpkgs.nixlore.dev>
In-Reply-To: <235441@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441/commits/184a55e674ddad20a70c15678c2eabebfd3f461c
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 9c97d66d1398..1ef895fb171d 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    versionCheck = postgresql.compareVersion "11" >= 0;
+    versionCheck = postgresql.compareVersion "13" >= 0;
   };
 
   meta = with lib; {
