From: "Christian Kauhaus" <christian@kauhaus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: 1.10.0 -> 1.10.1
Date: Sun, 06 Feb 2022 13:59:29 +0000
Message-ID: <158357.patch.35b89cf3ebbf@nixpkgs.nixlore.dev>
In-Reply-To: <158357@nixpkgs.nixlore.dev>
References: <158357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158357/commits/35b89cf3ebbfdc0f2e3ec2cb4ee37a6df6cca79f
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pick up new release which contains the pyyaml 6.x fix.
---
 pkgs/tools/security/vulnix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
index 037adda92eb6..90d4e0f509b9 100644
--- a/pkgs/tools/security/vulnix/default.nix
+++ b/pkgs/tools/security/vulnix/default.nix
@@ -6,11 +6,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "vulnix";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1d5mqpc4g1wkqcwxp8m9k130i3ii3q7n1n4b1fyb5wijidmyn3xv";
+    sha256 = "07v3ddvvhi3bslwrlin45kz48i3va2lzd6ny0blj5i2z8z40qcfm";
   };
 
   outputs = [ "out" "doc" "man" ];
