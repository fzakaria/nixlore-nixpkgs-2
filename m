From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] libsForQt5.maui-core: restrict platforms
Date: Mon, 24 Apr 2023 20:31:57 +0000
Message-ID: <228016.patch.50058841dbdc@nixpkgs.nixlore.dev>
In-Reply-To: <228016@nixpkgs.nixlore.dev>
References: <228016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228016/commits/50058841dbdca5eed17cb378857214b0b7f32f64
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/maui-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/maui-core/default.nix b/pkgs/development/libraries/maui-core/default.nix
index 4b9491ed9c32..8d6a81b93ffd 100644
--- a/pkgs/development/libraries/maui-core/default.nix
+++ b/pkgs/development/libraries/maui-core/default.nix
@@ -39,6 +39,7 @@ mkDerivation rec {
     # Missing license information https://github.com/Nitrux/maui-core/issues/1
     license = licenses.unfree;
     maintainers = with maintainers; [ onny ];
+    platforms = platforms.linux;
   };
 
 }
