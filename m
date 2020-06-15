From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bs1770gain: 0.5.2 -> 0.7.0
Date: Mon, 15 Jun 2020 15:22:15 +0000
Message-ID: <90504.patch.489b8e09f2b4@nixpkgs.nixlore.dev>
In-Reply-To: <90504@nixpkgs.nixlore.dev>
References: <90504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90504/commits/489b8e09f2b4db28cf4be3509d37f49be7a419d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bs1770gain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bs1770gain/default.nix b/pkgs/applications/audio/bs1770gain/default.nix
index 47de14ecb25c..23f057445a7f 100644
--- a/pkgs/applications/audio/bs1770gain/default.nix
+++ b/pkgs/applications/audio/bs1770gain/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bs1770gain";
-  version = "0.5.2";
+  version = "0.7.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/bs1770gain/${pname}-${version}.tar.gz";
-    sha256 = "1p6yz5q7czyf9ard65sp4kawdlkg40cfscr3b24znymmhs3p7rbk";
+    sha256 = "0a2dcaxvxy5m3a5sb1lhplsymvz3ypaiidc5xn9qy01h53zvyvkp";
   };
 
   buildInputs = [ ffmpeg_3 sox ];
