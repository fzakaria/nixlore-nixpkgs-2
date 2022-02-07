From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libpwquality: use src.tag
Date: Mon, 07 Feb 2022 22:15:39 +0000
Message-ID: <158513.patch.dc2b55db0ec4@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513/commits/dc2b55db0ec4736c598fdddaf75aefb90844024c
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpwquality/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index 5b774f4e17aa..3d9c4099eb45 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libpwquality";
     repo = "libpwquality";
-    rev = "${finalAttrs.pname}-${finalAttrs.version}";
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
     sha256 = "sha256-YjvHzd4iEBvg+qHOVJ7/y9HqyeT+QDalNE/jdNM9BNs=";
   };
 
