From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] postgresql_11: 11.19 -> 11.20
Date: Fri, 12 May 2023 13:30:44 +0000
Message-ID: <231475.patch.343356cec36c@nixpkgs.nixlore.dev>
In-Reply-To: <231475@nixpkgs.nixlore.dev>
References: <231475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231475/commits/343356cec36cc2817ad4e2393bacc89b7fde59a1
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/docs/release/11.20/
(cherry picked from commit c56299151cbbd9804f6a2e5aac3364355d9a9baf)
---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 817e2e90e2cf..08d38b77dabf 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -207,9 +207,9 @@ let
 in self: {
 
   postgresql_11 = self.callPackage generic {
-    version = "11.19";
+    version = "11.20";
     psqlSchema = "11.1"; # should be 11, but changing it is invasive
-    hash = "sha256-ExCeK3HxE5QFwnIB2jczphrOcu4cIo2cnwMg4GruFMI=";
+    hash = "sha256-PXyIgvZKfphTSgRCV9/uerrXelt9oSUI2F1yK5i1rM4=";
     this = self.postgresql_11;
     thisAttr = "postgresql_11";
     inherit self;
