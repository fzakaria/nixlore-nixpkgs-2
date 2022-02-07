From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libpwquality: avoid pname in src.tag
Date: Mon, 07 Feb 2022 22:15:41 +0000
Message-ID: <158513.patch.5fb4e3ce5b20@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513/commits/5fb4e3ce5b20cdd7246eeb590801429dc12a5862
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpwquality/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index f490b9fc4a38..d74bbf1cad33 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libpwquality";
     repo = "libpwquality";
-    tag = "${finalAttrs.pname}-${finalAttrs.version}";
+    tag = "libpwquality-${finalAttrs.version}";
     sha256 = "sha256-YjvHzd4iEBvg+qHOVJ7/y9HqyeT+QDalNE/jdNM9BNs=";
   };
 
