From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] postgresql_13: 13.10 -> 13.11
Date: Sat, 20 May 2023 16:32:02 +0000
Message-ID: <233045.patch.fbbb9c54ff40@nixpkgs.nixlore.dev>
In-Reply-To: <233045@nixpkgs.nixlore.dev>
References: <233045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233045/commits/fbbb9c54ff4035cae18298201a176c1104744d7f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/docs/release/13.11/
(cherry picked from commit 370e6c896d2cd9a596bd849a99f6a16da6971e2d)
---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 708a13c41618..ec532d47e8c7 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -225,9 +225,9 @@ in self: {
   };
 
   postgresql_13 = self.callPackage generic {
-    version = "13.10";
+    version = "13.11";
     psqlSchema = "13";
-    hash = "sha256-W7z1pW2FxE86iwWPtGhi/0nLyRg00H4pXQLm3jwhbfI=";
+    hash = "sha256-SZL/ZHIDVmtnDU5U3FMXSZomhWyTV20OqVG99r7lC/s=";
     this = self.postgresql_13;
     thisAttr = "postgresql_13";
     inherit self;
