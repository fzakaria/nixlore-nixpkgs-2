From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/servers/nosql/ferretdb/default.nix
Date: Sun, 28 Aug 2022 09:16:28 +0000
Message-ID: <188584.patch.d6f0c7e0bc66@nixpkgs.nixlore.dev>
In-Reply-To: <188584@nixpkgs.nixlore.dev>
References: <188584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188584/commits/d6f0c7e0bc66dd770c7e10eca5641ccea059ecaa
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/ferretdb/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
index f7c4cc434af9..01105ffd0b19 100644
--- a/pkgs/servers/nosql/ferretdb/default.nix
+++ b/pkgs/servers/nosql/ferretdb/default.nix
@@ -2,13 +2,14 @@
 , buildGoModule
 , fetchFromGitHub
 }:
+
 buildGoModule rec {
-  pname = "FerretDB";
+  pname = "ferretdb";
   version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "FerretDB";
-    repo = pname;
+    repo = "FerretDB";
     rev = "v${version}";
     sha256 = "sha256-WSdscZ1/Dix83RE95Iv61rdaSBWx1GMi6qOIPNus+ZI=";
   };
