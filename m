From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trigger-control: Add missing meta.platforms
Date: Wed, 28 Jun 2023 09:59:15 +0000
Message-ID: <240309.patch.9c38e1f07911@nixpkgs.nixlore.dev>
In-Reply-To: <240309@nixpkgs.nixlore.dev>
References: <240309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240309/commits/9c38e1f079113e76b6180351137806ce1a7f837c
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/trigger-control/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/games/trigger-control/default.nix b/pkgs/tools/games/trigger-control/default.nix
index 67ce995e04e4..0d1ef9ef1d47 100644
--- a/pkgs/tools/games/trigger-control/default.nix
+++ b/pkgs/tools/games/trigger-control/default.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Etaash-mathamsetty/trigger-control";
     license = licenses.mit;
     maintainers = with maintainers; [ azuwis ];
+    platforms = platforms.all;
   };
 }
