From: "Sam Parkinson" <sam.parkinson@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] write_stylus: update website and download url
Date: Fri, 14 Oct 2022 11:59:50 +0000
Message-ID: <195963.patch.c7a99a05335a@nixpkgs.nixlore.dev>
In-Reply-To: <195963@nixpkgs.nixlore.dev>
References: <195963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195963/commits/c7a99a05335a1711d6eca01d8eaa6eff891e9777
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/write_stylus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
index be20635c5001..5ae922842fb9 100644
--- a/pkgs/applications/graphics/write_stylus/default.nix
+++ b/pkgs/applications/graphics/write_stylus/default.nix
@@ -15,7 +15,7 @@ mkDerivation rec {
   version = "300";
 
   src = fetchurl {
-    url = "http://www.styluslabs.com/write/write${version}.tar.gz";
+    url = "http://styluslabs.com/write/write${version}.tar.gz";
     sha256 = "0h1wf3af7jzp3f3l8mlnshi83d7a4v4y8nfqfai4lmskyicqlz7c";
   };
 
@@ -52,7 +52,7 @@ mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://www.styluslabs.com/";
+    homepage = "http://styluslabs.com/";
     description = "Write is a word processor for handwriting";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.linux;
