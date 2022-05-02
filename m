From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] htop: make changelog url better clickable
Date: Mon, 02 May 2022 10:05:41 +0000
Message-ID: <171222.patch.9f0746f997cb@nixpkgs.nixlore.dev>
In-Reply-To: <171222@nixpkgs.nixlore.dev>
References: <171222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171222/commits/9f0746f997cbbadad1f69ccd97f89430f15daecb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/htop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 7024fdfb0cd2..74f8095a681f 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     platforms = platforms.all;
     maintainers = with maintainers; [ rob relrod ];
-    changelog = "https://github.com/htop-dev/${pname}/blob/${version}/ChangeLog";
+    changelog = "https://github.com/htop-dev/htop/blob/${version}/ChangeLog";
   };
 }
