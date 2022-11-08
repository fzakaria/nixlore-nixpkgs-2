From: "Gokul Swaminathan" <gokulswamilive@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discocss: 0.2.0 -> 0.2.1
Date: Tue, 08 Nov 2022 20:42:18 +0000
Message-ID: <200258.patch.7d300a1e48ca@nixpkgs.nixlore.dev>
In-Reply-To: <200258@nixpkgs.nixlore.dev>
References: <200258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200258/commits/7d300a1e48ca8413622083b2329a533536790bc7
X-GitHub-Login: chxp82q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/discocss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/discocss/default.nix b/pkgs/tools/misc/discocss/default.nix
index c44d37505155..e010541c7182 100644
--- a/pkgs/tools/misc/discocss/default.nix
+++ b/pkgs/tools/misc/discocss/default.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "discocss";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "mlvzk";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-afmQCOOZ1MwQkbZZNHYfq2+IRv2eOtYBrGVHzDEbUHw=";
+    sha256 = "sha256-Qp1EixARxEnpNM+Yhn00anR0Ll4aFmkeaGtNju/iWlY=";
   };
 
   dontBuild = true;
