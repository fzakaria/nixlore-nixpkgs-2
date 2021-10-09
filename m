From: "Emile" <mail@emile.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updated the indentation to 2 spaces
Date: Sat, 09 Oct 2021 13:04:42 +0000
Message-ID: <141102.patch.ffa4f5818afd@nixpkgs.nixlore.dev>
In-Reply-To: <141102@nixpkgs.nixlore.dev>
References: <141102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141102/commits/ffa4f5818afdc88bb4fe2ad4e5438d84f14bdf9c
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mapcidr/default.nix | 46 ++++++++++++++---------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/tools/misc/mapcidr/default.nix b/pkgs/tools/misc/mapcidr/default.nix
index 838a5caa12b9..2c8a80b28d0c 100644
--- a/pkgs/tools/misc/mapcidr/default.nix
+++ b/pkgs/tools/misc/mapcidr/default.nix
@@ -4,31 +4,31 @@
 }:
 
 buildGoModule rec {
-    pname = "mapcidr";
-    version = "0.0.8";
+  pname = "mapcidr";
+  version = "0.0.8";
 
-    src = fetchFromGitHub {
-        owner = "projectdiscovery";
-        repo = pname;
-        rev = "v${version}";
-        sha256 = "sha256-hlMIgSsSqvMx6Y7JnR7L9muTLWPfxDN5raJRezt99G0=";
-    };
+  src = fetchFromGitHub {
+    owner = "projectdiscovery";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-hlMIgSsSqvMx6Y7JnR7L9muTLWPfxDN5raJRezt99G0=";
+  };
 
-    vendorSha256 = "sha256-zp+XaSZgSMwJK+EEiTaJKBTPiKYaYpTtArnGBmHUGzE=";
+  vendorSha256 = "sha256-zp+XaSZgSMwJK+EEiTaJKBTPiKYaYpTtArnGBmHUGzE=";
 
-    modRoot = ".";
-    subPackages = [
-        "cmd/mapcidr"
-    ];
+  modRoot = ".";
+  subPackages = [
+    "cmd/mapcidr"
+  ];
 
-    meta = with lib; {
-        description = "Small utility program to perform multiple operations for a given subnet/CIDR ranges.";
-        longDescription = ''
-            mapCIDR is developed to ease load distribution for mass scanning
-            operations, it can be used both as a library and as independent CLI tool.
-        '';
-        homepage = "https://github.com/projectdiscovery/mapcidr";
-        license = licenses.mit;
-        maintainers = with maintainers; [ hanemile ];
-    };
+  meta = with lib; {
+    description = "Small utility program to perform multiple operations for a given subnet/CIDR ranges";
+    longDescription = ''
+      mapCIDR is developed to ease load distribution for mass scanning
+      operations, it can be used both as a library and as independent CLI tool.
+    '';
+    homepage = "https://github.com/projectdiscovery/mapcidr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hanemile ];
+  };
 }
