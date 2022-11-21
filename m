From: "borgmanJeremy" <46930769+borgmanJeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: Add darwin support
Date: Mon, 21 Nov 2022 18:35:07 +0000
Message-ID: <202228.patch.2d40e4bc7f61@nixpkgs.nixlore.dev>
In-Reply-To: <202228@nixpkgs.nixlore.dev>
References: <202228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202228/commits/2d40e4bc7f616feb53e6048aa8cbda83c89a7828
X-GitHub-Login: borgmanJeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/flameshot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
index ea1de3bb24d6..4f7f81b066e0 100644
--- a/pkgs/tools/misc/flameshot/default.nix
+++ b/pkgs/tools/misc/flameshot/default.nix
@@ -33,6 +33,6 @@ mkDerivation rec {
     homepage = "https://github.com/flameshot-org/flameshot";
     maintainers = with maintainers; [ scode oxalica ];
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
