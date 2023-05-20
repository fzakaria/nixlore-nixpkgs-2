From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] postgresql_15: 15.2 -> 15.3
Date: Sat, 20 May 2023 16:32:04 +0000
Message-ID: <233045.patch.88ba7bde645a@nixpkgs.nixlore.dev>
In-Reply-To: <233045@nixpkgs.nixlore.dev>
References: <233045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233045/commits/88ba7bde645a8fedafc5d760ed03aeaa5be98600
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/docs/release/15.3/
(cherry picked from commit 3abafec08f228c6c592c8d7f8b449dff00bdb702)
---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 0af4f0210ebb..36e0c74cfed5 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -243,9 +243,9 @@ in self: {
   };
 
   postgresql_15 = self.callPackage generic {
-    version = "15.2";
+    version = "15.3";
     psqlSchema = "15";
-    hash = "sha256-maIXH8PWtbX1a3V6ejy4XVCaOOQnOAXe8jlB7SuEaMc=";
+    hash = "sha256-/8fUiR8A/79cP06rf7vO2EYLjA7mPFpRZxM7nmWZ2TI=";
     this = self.postgresql_15;
     thisAttr = "postgresql_15";
     inherit self;
