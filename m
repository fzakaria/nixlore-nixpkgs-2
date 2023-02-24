From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monitor: 0.15.1 -> 0.15.1-1
Date: Fri, 24 Feb 2023 02:16:59 +0000
Message-ID: <217952.patch.92b5170d6012@nixpkgs.nixlore.dev>
In-Reply-To: <217952@nixpkgs.nixlore.dev>
References: <217952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217952/commits/92b5170d6012485b82ac35cc9e0b26ef08ded9ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/monitor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
index f247b1292c4c..d872a47521a5 100644
--- a/pkgs/applications/system/monitor/default.nix
+++ b/pkgs/applications/system/monitor/default.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "monitor";
-  version = "0.15.1";
+  version = "0.15.1-1";
 
   src = fetchFromGitHub {
     owner = "stsdc";
     repo = "monitor";
     rev = version;
-    sha256 = "sha256-3Kgpb0gOVpsufevz4ZIsIngl/Djckft8nJW+wBgfp4A=";
+    sha256 = "sha256-UafaxR2hFPrvVzFzx5uFFCHkbMQKYee5Zg900by2WI0=";
     fetchSubmodules = true;
   };
 
