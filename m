From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pv: remove name override
Date: Sat, 24 Sep 2022 09:10:26 +0000
Message-ID: <192739.patch.a77fb8ecfa52@nixpkgs.nixlore.dev>
In-Reply-To: <192739@nixpkgs.nixlore.dev>
References: <192739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192739/commits/a77fb8ecfa52310775ba0db4b021e4407a1a1311
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pv/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
index 6bc92b147689..4438662de385 100644
--- a/pkgs/tools/misc/pv/default.nix
+++ b/pkgs/tools/misc/pv/default.nix
@@ -7,7 +7,6 @@
 stdenv.mkDerivation rec {
   pname = "pv";
   version = "1.6.20";
-  name = "pv-1.6.20";
 
   src = fetchurl {
     url = "https://www.ivarch.com/programs/sources/pv-${version}.tar.bz2";
