From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] pv: remove name override
Date: Mon, 05 Sep 2022 06:39:13 +0000
Message-ID: <189813.patch.a77fb8ecfa52@nixpkgs.nixlore.dev>
In-Reply-To: <189813@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813/commits/a77fb8ecfa52310775ba0db4b021e4407a1a1311
X-GitHub-Login: PhilippWoelfel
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
