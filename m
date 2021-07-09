From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tabnine: add lovesegfault as maintainer
Date: Fri, 09 Jul 2021 17:38:21 +0000
Message-ID: <129777.patch.c4212c8bf6ac@nixpkgs.nixlore.dev>
In-Reply-To: <129777@nixpkgs.nixlore.dev>
References: <129777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129777/commits/c4212c8bf6ac7a25d7e011257de7128fc491a4e9
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tabnine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
index b1b10b783c3f..d4fc2e3dcf35 100644
--- a/pkgs/development/tools/tabnine/default.nix
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
     description = "Smart Compose for code that uses deep learning to help you write code faster";
     license = licenses.unfree;
     platforms = [ "x86_64-darwin" "x86_64-linux" ];
+    maintainers = with maintainers; [ lovesegfault ];
   };
 }
