From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/42] postgresql_12: 12.14 -> 12.15
Date: Sat, 20 May 2023 16:32:01 +0000
Message-ID: <233045.patch.921d7b85d9db@nixpkgs.nixlore.dev>
In-Reply-To: <233045@nixpkgs.nixlore.dev>
References: <233045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233045/commits/921d7b85d9db63ff13989550c5ce3d4809f3e40c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/docs/release/12.15/
(cherry picked from commit b201c295c73892f7d607e78174a64a2f45d5e609)
---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 08d38b77dabf..708a13c41618 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -216,9 +216,9 @@ in self: {
   };
 
   postgresql_12 = self.callPackage generic {
-    version = "12.14";
+    version = "12.15";
     psqlSchema = "12";
-    hash = "sha256-eFYQI304LIQtNW40cTjljAb/6uJA5swLUqxevMMNBD4=";
+    hash = "sha256-u1IG4oZMHEV5k4uW6mCW0VXyKr8tLMKqV1cePEyxKzY=";
     this = self.postgresql_12;
     thisAttr = "postgresql_12";
     inherit self;
