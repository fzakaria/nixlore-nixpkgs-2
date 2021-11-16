From: =?utf-8?q?Kristoffer_F=C3=B8llesdal?= <kfollesdal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.databricks-connect: 9.1.2 -> 9.1.3
Date: Tue, 16 Nov 2021 14:32:11 +0000
Message-ID: <146250.patch.bdf1f4821038@nixpkgs.nixlore.dev>
In-Reply-To: <146250@nixpkgs.nixlore.dev>
References: <146250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146250/commits/bdf1f482103890cde7ac56d6d0f5b63897a23649
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/databricks-connect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
index 3b1e97907bd2..75f0593de8be 100644
--- a/pkgs/development/python-modules/databricks-connect/default.nix
+++ b/pkgs/development/python-modules/databricks-connect/default.nix
@@ -36,7 +36,7 @@ let
   };
 in {
   databricks-connect_9 = mkDatabricks {
-    version = "9.1.2";
-    sha256 = "9672aae60b299de58a527f320df45769cadf436398e21f4ce73424a25badb7a7";
+    version = "9.1.3";
+    sha256 = "sha256-awA8zX6a4n2CkWSrfG9bE+QKUyVBAQae2k+deBeErX8=";
   };
 }
