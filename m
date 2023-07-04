From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symfony-cli: add meta.mainProgram
Date: Tue, 04 Jul 2023 09:23:16 +0000
Message-ID: <241449.patch.9cf1e8c11113@nixpkgs.nixlore.dev>
In-Reply-To: <241449@nixpkgs.nixlore.dev>
References: <241449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241449/commits/9cf1e8c111137e582c7bd96de8cc1b63b5be93a7
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/symfony-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
index 220c9504326c..f17f00e79da3 100644
--- a/pkgs/development/tools/symfony-cli/default.nix
+++ b/pkgs/development/tools/symfony-cli/default.nix
@@ -32,5 +32,6 @@ buildGoModule rec {
     homepage = "https://github.com/symfony-cli/symfony-cli";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ drupol ];
+    mainProgram = "symfony";
   };
 }
