From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-bin-tool: 2.2.1 -> 3.0
Date: Wed, 15 Dec 2021 04:53:05 +0000
Message-ID: <150798.patch.d6158ff0ee25@nixpkgs.nixlore.dev>
In-Reply-To: <150798@nixpkgs.nixlore.dev>
References: <150798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150798/commits/d6158ff0ee2578568a5c18510b39bd9755e199b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index fac922628752..dd26ce887eaa 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -28,13 +28,13 @@
 }:
 buildPythonApplication rec {
   pname = "cve-bin-tool";
-  version = "2.2.1";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "cve-bin-tool";
     rev = "v${version}";
-    sha256 = "087w7fsc4vd4sjz8ww6q71b108yhz94ydr76d99rhlmcqsq7fihs";
+    sha256 = "1fmdnlhi03fdr4d4n7ydf6m0gx0cl77n3db8ldbs3m9zryblhzpr";
   };
 
   # Wants to open a sqlite database, access the internet, etc
