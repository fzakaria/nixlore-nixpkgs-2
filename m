From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] license-generator: 0.8.1 -> 1.0.0
Date: Sat, 11 Feb 2023 16:00:25 +0000
Message-ID: <215842.patch.5b7d66bc32ce@nixpkgs.nixlore.dev>
In-Reply-To: <215842@nixpkgs.nixlore.dev>
References: <215842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215842/commits/5b7d66bc32ce6d89df5af4f880435137804bef64
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/license-generator/default.nix | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/license-generator/default.nix b/pkgs/tools/misc/license-generator/default.nix
index b880c66f971c..5662b356f34e 100644
--- a/pkgs/tools/misc/license-generator/default.nix
+++ b/pkgs/tools/misc/license-generator/default.nix
@@ -1,20 +1,20 @@
 { lib, fetchCrate, rustPlatform }:
 
 rustPlatform.buildRustPackage rec {
-    pname = "license-generator";
-    version = "0.8.1";
+  pname = "license-generator";
+  version = "1.0.0";
 
-    src = fetchCrate {
-      inherit pname version;
-      sha256 = "sha256-ZVhsbaJJ9WBcQPx2yikIAQJeBXwC6ZAJkfCRmokNV3I=";
-    };
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-ijA/AqLeQ9/XLeCriWNUA6R3iKyq+QPDH5twSvqFmEA=";
+  };
 
-    cargoSha256 = "sha256-Yh9q/aYHXUF2eIFpJ7ccgeyIO5mQMgRDCNr+ZyS166Y=";
+  cargoHash = "sha256-FfkCV4anPHElGGIOYDSzHam5ohVGpOgtu/nM0aw9HzU=";
 
-    meta = with lib; {
-      description = "Command-line tool for generating license files";
-      homepage = "https://github.com/azu/license-generator";
-      license = licenses.mit;
-      maintainers = with maintainers; [ loicreynier ];
-    };
+  meta = with lib; {
+    description = "Command-line tool for generating license files";
+    homepage = "https://github.com/azu/license-generator";
+    license = licenses.mit;
+    maintainers = with maintainers; [ loicreynier ];
+  };
 }
