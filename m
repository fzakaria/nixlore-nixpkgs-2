From: "ARC" <63401009+Grubben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/libraries/nyan/default.nix
Date: Thu, 24 Nov 2022 17:56:53 +0000
Message-ID: <202714.patch.3bb9610721bc@nixpkgs.nixlore.dev>
In-Reply-To: <202714@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714/commits/3bb9610721bc13033bb3a2b687d564cacdb76561
X-GitHub-Login: Grubben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgpl3 -> lgpl3Plus

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/development/libraries/nyan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
index 3fc6c6d678a8..80b1eefbdf20 100644
--- a/pkgs/development/libraries/nyan/default.nix
+++ b/pkgs/development/libraries/nyan/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
       Nyan stores hierarchical objects with key-value pairs in a database with the key idea that changes in a parent affect all children. We created nyan because there existed no suitable language to properly represent the enormous complexity of storing the data for openage.
     '';
     homepage = "https://openage.sft.mx";
-    license = licenses.lgpl3;
+    license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ Grubben ];
     platforms = platforms.unix;
   };
