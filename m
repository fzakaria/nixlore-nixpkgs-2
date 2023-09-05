From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pc: add meta.mainProgram
Date: Tue, 05 Sep 2023 20:14:56 +0000
Message-ID: <253508.patch.502a08376864@nixpkgs.nixlore.dev>
In-Reply-To: <253508@nixpkgs.nixlore.dev>
References: <253508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253508/commits/502a08376864b2c4b731845d1e5234ba9f8e076f
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/pc/default.nix b/pkgs/tools/misc/pc/default.nix
index ecf0122f08698..6e9c23ee6d8aa 100644
--- a/pkgs/tools/misc/pc/default.nix
+++ b/pkgs/tools/misc/pc/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ moody ];
     platforms = lib.platforms.unix;
+    mainProgram = "pc";
   };
 })
