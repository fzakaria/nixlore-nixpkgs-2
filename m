From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fastnetmon-advanced: maintained by wdz
Date: Tue, 12 Sep 2023 13:24:23 +0000
Message-ID: <254753.patch.39a7e3d1c642@nixpkgs.nixlore.dev>
In-Reply-To: <254753@nixpkgs.nixlore.dev>
References: <254753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254753/commits/39a7e3d1c64249b561e40e64f84001837b03c3ca
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/fastnetmon-advanced/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/fastnetmon-advanced/default.nix b/pkgs/servers/fastnetmon-advanced/default.nix
index 35c1707a2d5a..e1422ed1379b 100644
--- a/pkgs/servers/fastnetmon-advanced/default.nix
+++ b/pkgs/servers/fastnetmon-advanced/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     description = "A high performance DDoS detector / sensor - commercial edition";
     homepage = "https://fastnetmon.com";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ yuka ];
+    maintainers = teams.wdz.members;
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
   };
