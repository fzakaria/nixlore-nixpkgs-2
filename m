From: "be7a" <bela.stoyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pferd: 3.1.0 -> 3.2.0
Date: Thu, 05 Aug 2021 18:20:11 +0000
Message-ID: <132808.patch.aed3d0aedb38@nixpkgs.nixlore.dev>
In-Reply-To: <132808@nixpkgs.nixlore.dev>
References: <132808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132808/commits/aed3d0aedb38fcae53c8fad4271561d1628f0c45
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pferd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
index c964a334553c..5c88ea2349f7 100644
--- a/pkgs/tools/misc/pferd/default.nix
+++ b/pkgs/tools/misc/pferd/default.nix
@@ -5,14 +5,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pferd";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Garmelon";
     repo = "PFERD";
     rev = "v${version}";
-    sha256 = "08kcl1c8z8qx65dfz5ghmbfqyjgkng4g9ymcnhydiz8j27smkj5d";
+    sha256 = "0r75a128r8ghrccc1flmpxblfrab5kg6fypzrlfmv2aqhkqg1brb";
   };
 
   propagatedBuildInputs = with python3Packages; [
