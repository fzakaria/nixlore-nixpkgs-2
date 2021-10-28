From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] survex: 1.2.44 -> 1.2.45
Date: Thu, 28 Oct 2021 20:05:30 +0000
Message-ID: <143460.patch.3dad36ee8e69@nixpkgs.nixlore.dev>
In-Reply-To: <143460@nixpkgs.nixlore.dev>
References: <143460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143460/commits/3dad36ee8e690345f85eeae11532848cb0766d39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/survex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
index 277230965884..3a435ff77f8e 100644
--- a/pkgs/applications/misc/survex/default.nix
+++ b/pkgs/applications/misc/survex/default.nix
@@ -24,7 +24,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "survex";
-  version = "1.2.44";
+  version = "1.2.45";
 
   nativeBuildInputs = [ docbook5 docbook2x autoreconfHook pkg-config perlenv python ];
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = "git://git.survex.com/survex";
     rev = version;
-    sha256 = "11gaqmabrf3av665jy3mr0m8hg76fmvnd0g3rghzmyh8d8v6xk34";
+    sha256 = "sha256-HwFVG94s75Wr89maaocfvuUkUZ4K4LeCuXffpGCz6ow=";
   };
 
   enableParallelBuilding = true;
