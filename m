From: "0xmRTT" <0xmRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fix: update maintainer
Date: Sun, 16 Apr 2023 09:23:23 +0000
Message-ID: <226428.patch.eb26fd190785@nixpkgs.nixlore.dev>
In-Reply-To: <226428@nixpkgs.nixlore.dev>
References: <226428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226428/commits/eb26fd190785abb0397613be62356a230375cdbd
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/elastic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/elastic/default.nix b/pkgs/applications/misc/elastic/default.nix
index e141ac396e69..a82c2c0ce4bc 100644
--- a/pkgs/applications/misc/elastic/default.nix
+++ b/pkgs/applications/misc/elastic/default.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     mainProgram = "app.drey.Elastic";
     license = licenses.gpl3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ 0xMRTT ];
+    maintainers = with maintainers; [ _0xMRTT ];
   };
 }
