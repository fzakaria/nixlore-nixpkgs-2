From: "Shaun Smiley" <senorsmile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Anki-bin 2.1.52: add platform aarch64-darwin
Date: Fri, 13 May 2022 22:57:37 +0000
Message-ID: <172938.patch.25a2c6d798d6@nixpkgs.nixlore.dev>
In-Reply-To: <172938@nixpkgs.nixlore.dev>
References: <172938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172938/commits/25a2c6d798d66c4be071a2072bd567306f86081a
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index 4784c181e176..45ec432dc7ba 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -44,7 +44,7 @@ let
 
   meta = with lib; {
     inherit (anki.meta) license homepage description longDescription;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
     maintainers = with maintainers; [ atemu ];
   };
 
