From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] mariadb_109: 10.9.5 -> 10.9.6
Date: Wed, 10 May 2023 16:31:33 +0000
Message-ID: <231109.patch.c2420efef8ec@nixpkgs.nixlore.dev>
In-Reply-To: <231109@nixpkgs.nixlore.dev>
References: <231109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231109/commits/c2420efef8ec093cff71303cb23e2035d2859762
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/kb/en/mariadb-10-9-6-release-notes/
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 26eaadbaee98..700f30815d7e 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -269,8 +269,8 @@ in
     };
     mariadb_109 = self.callPackage generic {
       # Supported until 2023-08. TODO: remove ahead of 23.05 branchoff?
-      version = "10.9.5";
-      hash = "sha256-CXYrdcZEuUEukV0w4bJm3tc5ZRf8L9hrvmf+zDcGWtw=";
+      version = "10.9.6";
+      hash = "sha256-/m9Sh/zMamW4u8yuCehB4F3AdvzBMBcHiFTKOH6riuk=";
       inherit (self.darwin) cctools;
       inherit (self.darwin.apple_sdk.frameworks) CoreServices;
     };
