From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: rpcs3: added neonfuz as maintainer
Date: Fri, 16 Oct 2020 23:23:53 +0000
Message-ID: <100773.patch.d33db239d557@nixpkgs.nixlore.dev>
In-Reply-To: <100773@nixpkgs.nixlore.dev>
References: <100773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100773/commits/d33db239d557f8df16ccac8473b529e90c4a8d5e
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/rpcs3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
index fbcb0592d86f..c672a9bf6bbd 100644
--- a/pkgs/misc/emulators/rpcs3/default.nix
+++ b/pkgs/misc/emulators/rpcs3/default.nix
@@ -49,7 +49,7 @@ mkDerivation {
   meta = with lib; {
     description = "PS3 emulator/debugger";
     homepage = "https://rpcs3.net/";
-    maintainers = with maintainers; [ abbradar nocent ];
+    maintainers = with maintainers; [ abbradar neonfuz nocent ];
     license = licenses.gpl2;
     platforms = [ "x86_64-linux" ];
   };
