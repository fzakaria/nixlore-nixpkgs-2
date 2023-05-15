From: "Adam Rabjerg" <rabjerg@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Corrected meta.Program -> meta.mainProgram
Date: Mon, 15 May 2023 15:31:31 +0000
Message-ID: <232059.patch.4342c180316b@nixpkgs.nixlore.dev>
In-Reply-To: <232059@nixpkgs.nixlore.dev>
References: <232059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232059/commits/4342c180316b164f5d950be8e858a9fdc59ca6f9
X-GitHub-Login: B1-Rabjerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/fritzing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
index 19ff89a4a0ca..d5779abc2c6b 100644
--- a/pkgs/applications/science/electronics/fritzing/default.nix
+++ b/pkgs/applications/science/electronics/fritzing/default.nix
@@ -81,6 +81,6 @@ stdenv.mkDerivation rec {
     license = with licenses; [ gpl3 cc-by-sa-30 ];
     maintainers = with maintainers; [ robberer muscaln ];
     platforms = platforms.linux;
+    mainProgram = "Fritzing";
   };
-  Program = "Fritzing";
 }
