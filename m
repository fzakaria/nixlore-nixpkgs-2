From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubico-piv-tool: add anthonyroussel to maintainers
Date: Tue, 06 Sep 2022 22:29:48 +0000
Message-ID: <190066.patch.3b8f466ff04e@nixpkgs.nixlore.dev>
In-Reply-To: <190066@nixpkgs.nixlore.dev>
References: <190066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190066/commits/3b8f466ff04ee2ff3ebc9fd69193be575172ce31
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yubico-piv-tool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
index 08aee151823a..60fc7c2ac709 100644
--- a/pkgs/tools/misc/yubico-piv-tool/default.nix
+++ b/pkgs/tools/misc/yubico-piv-tool/default.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.bsd2;
     platforms = platforms.all;
-    maintainers = with maintainers; [ viraptor ];
+    maintainers = with maintainers; [ viraptor anthonyroussel ];
   };
 }
