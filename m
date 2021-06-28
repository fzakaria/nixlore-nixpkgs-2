From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] citra 2020-12-07 -> 2021-06-22.
Date: Mon, 28 Jun 2021 19:33:36 +0000
Message-ID: <128541.patch.fc8104499aa5@nixpkgs.nixlore.dev>
In-Reply-To: <128541@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541/commits/fc8104499aa531015074f95d1eecc20caef8074b
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index ae7228c22460..1862fcd722ea 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation {
   pname = "citra";
-  version = "2020-12-07";
+  version = "2021-06-22";
 
   # Submodules
   src = fetchgit {
     url = "https://github.com/citra-emu/citra";
-    rev = "3f13e1cc2419fac837952c44d7be9db78b054a2f";
-    sha256 = "1bbg8cwrgncmcavqpj3yp4dbfkip1i491krp6dcpgvsd5yfr7f0v";
+    rev = "5241032fc58b322e0ede29966dd28490ef0c3cb8";
+    sha256 = "0rgwv5cabd6kkfbsak3fwbx7skkg0x31z4qs4c6afd6y4hda1vxv";
   };
 
   nativeBuildInputs = [ cmake ];
