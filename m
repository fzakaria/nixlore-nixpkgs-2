From: "Dr Zoidberg" <jakob@mast3rsoft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclear: 0.6.6 -> 0.6.17
Date: Sat, 29 Jan 2022 09:07:58 +0000
Message-ID: <157249.patch.5c418bce566e@nixpkgs.nixlore.dev>
In-Reply-To: <157249@nixpkgs.nixlore.dev>
References: <157249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157249/commits/5c418bce566eec94a3d7bfff68340387ebb84c9d
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/nuclear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
index e107f44cf6f1..5504db3607ad 100644
--- a/pkgs/applications/audio/nuclear/default.nix
+++ b/pkgs/applications/audio/nuclear/default.nix
@@ -1,12 +1,12 @@
 { appimageTools, lib, fetchurl }:
 let
   pname = "nuclear";
-  version = "0.6.6";
+  version = "0.6.17";
   name = "${pname}-v${version}";
 
   src = fetchurl {
     url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}.AppImage";
-    sha256 = "0c1335m76fv0wfbk07s8r6ln7zbmlqd66052gqfisakl8a1aafl6";
+    sha256 = "M5nTsAUMItFDb1wd9mGDAnj+PgHMYMYiMtvtlc3GqVk=";
   };
 
   appimageContents = appimageTools.extract { inherit name src; };
