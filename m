From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: 2.2.10 -> 2.3.0
Date: Wed, 28 Apr 2021 10:19:11 +0000
Message-ID: <121000.patch.5c296294a901@nixpkgs.nixlore.dev>
In-Reply-To: <121000@nixpkgs.nixlore.dev>
References: <121000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121000/commits/5c296294a901dee36eb3f808601b4626d7a0dec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/expat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
index ba9fb2b177de..874cbc4f4c71 100644
--- a/pkgs/development/libraries/expat/default.nix
+++ b/pkgs/development/libraries/expat/default.nix
@@ -6,13 +6,13 @@
 # files.
 
 let
-  version = "2.2.10";
+  version = "2.3.0";
 in stdenv.mkDerivation rec {
   name = "expat-${version}";
 
   src = fetchurl {
     url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${name}.tar.xz";
-    sha256 = "sha256-Xf5Tj4tbY/A+mO2sUg19mmpNIuSC5cltTQb8xUhcJfI=";
+    sha256 = "sha256-yqNPmbbjvOqFAlB+tlSaCoRRCyRKdI37KHJxstR0Z6k=";
   };
 
   outputs = [ "out" "dev" ]; # TODO: fix referrers
