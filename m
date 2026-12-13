From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megacmd: 2.7.1 -> 2.8.1
Date: Sun, 13 Dec 2026 13:30:32 +0000
Message-ID: <601854.patch.10ffc499b08b@nixpkgs.nixlore.dev>
In-Reply-To: <601854@nixpkgs.nixlore.dev>
References: <601854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601854/commits/10ffc499b08b961fe25198f118aa100d55fcc804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megacmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index af1aed4b684b..eb7d4159af51 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "megacmd";
-  version = "2.7.1";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "meganz";
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "${finalAttrs.version}_Linux";
     fetchSubmodules = true;
     postCheckout = "git -C $out/sdk rev-parse --short HEAD > $out/sdk/.gitrev";
-    hash = "sha256-tG/V/xy0ga8umMhpsAQ6tzxJuSJc28X8f1FXH2FfBwc=";
+    hash = "sha256-4CK95ya9EKRYkCrr/hHO16HOCxz7398bJUHvG7P+8t8=";
   };
 
   __structuredAttrs = true;
