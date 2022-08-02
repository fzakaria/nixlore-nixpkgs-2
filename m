From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victor-mono: 1.5.3 -> 1.5.4
Date: Tue, 02 Aug 2022 06:46:15 +0000
Message-ID: <184753.patch.3dc6f6e33dea@nixpkgs.nixlore.dev>
In-Reply-To: <184753@nixpkgs.nixlore.dev>
References: <184753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184753/commits/3dc6f6e33dead8cc407c4ad4993760aa3a7e4648
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/victor-mono/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
index 11d3f1d25bae..e351cea9fdb4 100644
--- a/pkgs/data/fonts/victor-mono/default.nix
+++ b/pkgs/data/fonts/victor-mono/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchzip }:
 
 let
-  version = "1.5.3";
+  version = "1.5.4";
 in
 fetchzip {
   name = "victor-mono-${version}";
@@ -25,7 +25,7 @@ fetchzip {
     rm -r $out/{EOT,WOFF,WOFF2}
   '';
 
-  sha256 = "sha256-3TGpUDBJ24NEJb00oaJAHEbjC58bSthohzqM1klVDGA=";
+  sha256 = "sha256-1si0d2lpuXaDcSc3giVMMMbZc/eKbHKU3wmwfYHZ8o0=";
 
   meta = with lib; {
     description = "Free programming font with cursive italics and ligatures";
