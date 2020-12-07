From: "iamdenchik" <bazukajo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update sha
Date: Mon, 07 Dec 2020 11:18:24 +0000
Message-ID: <106164.patch.40da8761537b@nixpkgs.nixlore.dev>
In-Reply-To: <106164@nixpkgs.nixlore.dev>
References: <106164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106164/commits/40da8761537b6a5466ea77064bb89fe94a53e8b8
X-GitHub-Login: iamdenchik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ipmiview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ipmiview/default.nix b/pkgs/applications/misc/ipmiview/default.nix
index 851022899d9f..4b740a943c07 100644
--- a/pkgs/applications/misc/ipmiview/default.nix
+++ b/pkgs/applications/misc/ipmiview/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_${version}_build.${buildVersion}_bundleJRE_Linux_x64.tar.gz";
-    sha256 = "0ba0694krj2q77zwdn22v2qzjdy52a7ryhgc3m51s7p17ahigz97";
+    sha256 = "1k2cjpq73j2d4vnjj7q9b38pbccjmls1qp1zy2vb1iv2yh2d76z6";
   };
 
   nativeBuildInputs = [ patchelf makeWrapper ];
