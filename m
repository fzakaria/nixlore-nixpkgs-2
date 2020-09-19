From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_foot:_1.4.4_=E2=86=92_1.5.0?=
Date: Sat, 19 Sep 2020 10:43:21 +0000
Message-ID: <98270.patch.0568355753c0@nixpkgs.nixlore.dev>
In-Reply-To: <98270@nixpkgs.nixlore.dev>
References: <98270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98270/commits/0568355753c01fb5b22aee1d2f8e303aa6501ad7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/foot/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/foot/default.nix b/pkgs/applications/misc/foot/default.nix
index 02909ee1f2fc..d5c694ce6781 100644
--- a/pkgs/applications/misc/foot/default.nix
+++ b/pkgs/applications/misc/foot/default.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation rec {
   pname = "foot";
-  version = "1.4.4";
+  version = "1.5.0";
 
   src = fetchgit {
     url = "https://codeberg.org/dnkl/foot.git";
     rev = "${version}";
-    sha256 = "1cr4sz075v18clh8nlvgyxlbvfkhbsg0qrqgnclip5rwa24ry1lg";
+    sha256 = "0k1aqwydbybf94nag93b92d78rzn4zk3dr5n4mm9lvr76fys3kfs";
   };
 
   nativeBuildInputs = [
@@ -34,5 +34,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = [ maintainers.sternenseemann ];
     platforms = platforms.linux;
+    changelog = "https://codeberg.org/dnkl/foot/releases/tag/${version}";
   };
 }
