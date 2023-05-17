From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] goflow2: change maintainers to wdz team
Date: Wed, 17 May 2023 20:04:54 +0000
Message-ID: <232490.patch.4807c8b27308@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490/commits/4807c8b27308013fb7c1c1e5c5ee746bb5c3d012
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/goflow2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/goflow2/default.nix b/pkgs/tools/networking/goflow2/default.nix
index 1a339267713f..fda39538014d 100644
--- a/pkgs/tools/networking/goflow2/default.nix
+++ b/pkgs/tools/networking/goflow2/default.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
     description = "High performance sFlow/IPFIX/NetFlow Collector";
     homepage = "https://github.com/netsampler/goflow2";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ yuka ];
+    maintainers = teams.wdz.members;
     mainProgram = "goflow2";
   };
 }
