From: "Netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vbam: add netali to maintainers
Date: Thu, 15 Dec 2022 13:46:54 +0000
Message-ID: <206249.patch.9eebb01ff536@nixpkgs.nixlore.dev>
In-Reply-To: <206249@nixpkgs.nixlore.dev>
References: <206249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206249/commits/9eebb01ff536bee57466769e446dc23f934479ea
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/vbam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/vbam/default.nix b/pkgs/applications/emulators/vbam/default.nix
index c641c58dd6bc..4f480e67ee5e 100644
--- a/pkgs/applications/emulators/vbam/default.nix
+++ b/pkgs/applications/emulators/vbam/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   meta =  with lib; {
     description = "A merge of the original Visual Boy Advance forks";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ lassulus ];
+    maintainers = with maintainers; [ lassulus netali ];
     homepage = "https://vba-m.com/";
     platforms = lib.platforms.linux;
     badPlatforms = [ "aarch64-linux" ];
