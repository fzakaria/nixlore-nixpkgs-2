From: "Erik Oosting" <erik99.oosting@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed URL for UT2004 demo
Date: Tue, 13 Oct 2020 15:33:04 +0000
Message-ID: <100424.patch.721bf9e07715@nixpkgs.nixlore.dev>
In-Reply-To: <100424@nixpkgs.nixlore.dev>
References: <100424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100424/commits/721bf9e0771544b217aca36f83baa6f1e9fe8837
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vlaai.snt.utwente.nl does not exist anymore and has been replaced by
ftp.snt.utwente.nl. Actually it has been this way for quite a while...
---
 pkgs/games/ut2004/demo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ut2004/demo.nix b/pkgs/games/ut2004/demo.nix
index cb7c0208f105..5b501022e2a6 100644
--- a/pkgs/games/ut2004/demo.nix
+++ b/pkgs/games/ut2004/demo.nix
@@ -11,7 +11,7 @@ in stdenv.mkDerivation rec {
   version = "3334";
 
   src = fetchurl {
-    url = "http://vlaai.snt.utwente.nl/pub/games/UT2004/demo/UT2004-LNX-Demo${version}.run.gz";
+    url = "http://ftp.snt.utwente.nl/pub/games/UT2004/demo/UT2004-LNX-Demo${version}.run.gz";
     sha256 = "0d5f84qz8l1rg16yzx2k4ikr46n9iwj68na1bqi87wrww7ck6jh7";
   };
 
