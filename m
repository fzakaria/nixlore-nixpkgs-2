From: "meutraa" <paul@lost.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: 1.15.2r161 -> 1.16.1r114
Date: Sat, 25 Jul 2020 13:19:49 +0000
Message-ID: <93818.patch.714eb3de2757@nixpkgs.nixlore.dev>
In-Reply-To: <93818@nixpkgs.nixlore.dev>
References: <93818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93818/commits/714eb3de275774155d1689c0df79c30d3d169dc1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 9695a3500586..1c710f55406d 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, jre }:
 let
-  mcVersion = "1.15.2";
-  buildNum = "161";
+  mcVersion = "1.16.1";
+  buildNum = "114";
   jar = fetchurl {
     url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
-    sha256 = "1jngj5djs1fjdj25wg9iszw0dsp56f386j8ydms7x4ky8s8kxyms";
+    sha256 = "1n144v89fncdbghgz2r2ky783zb2gil24f7fs84lkz1v70r5cm8n";
   };
 in stdenv.mkDerivation {
   pname = "papermc";
