From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnst: 0.3.0-alpha -> 0.3.1-alpha
Date: Sun, 13 Dec 2026 14:31:13 +0000
Message-ID: <601879.patch.8d1c5f9525b4@nixpkgs.nixlore.dev>
In-Reply-To: <601879@nixpkgs.nixlore.dev>
References: <601879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601879/commits/8d1c5f9525b4abdcd44d5ed62f10593240b98952
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnst/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnst/package.nix b/pkgs/by-name/dn/dnst/package.nix
index 43f56caeaa3a..293d90e4f4a1 100644
--- a/pkgs/by-name/dn/dnst/package.nix
+++ b/pkgs/by-name/dn/dnst/package.nix
@@ -10,14 +10,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnst";
-  version = "0.3.0-alpha";
+  version = "0.3.1-alpha";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "dnst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rXrjHxUJI+D6lLCAVEGr4OGE60eKhxvVe56YV0TFqM8=";
+    hash = "sha256-Kk3srth/xBno28IThHQBJPQDRlftdHAZbjwlQ7U+FzU=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-70F8vajZSLkBS1YWFVSXhPwYGM1WHYUaGps4fhtRYkk=";
+  cargoHash = "sha256-csecmAQj1LF46jYMxf28sfF1C23RvaY1SDUe049NQrc=";
 
   postInstall = ''
     mkdir -p $out/libexec
