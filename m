From: "Sarunas Valaskevicius" <rakatan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openjdk11: add src.zip for IDEs
Date: Mon, 10 Aug 2020 13:42:41 +0000
Message-ID: <95081.patch.7cee92a1cc65@nixpkgs.nixlore.dev>
In-Reply-To: <95081@nixpkgs.nixlore.dev>
References: <95081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95081/commits/7cee92a1cc654dcf3c36422e6ea7d545fa6625d4
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/11.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/openjdk/11.nix b/pkgs/development/compilers/openjdk/11.nix
index 5011fd39e2f0..868b2b9cb610 100644
--- a/pkgs/development/compilers/openjdk/11.nix
+++ b/pkgs/development/compilers/openjdk/11.nix
@@ -77,6 +77,7 @@ let
       mkdir -p $out/lib
 
       mv build/*/images/jdk $out/lib/openjdk
+      mv build/*/support/src.zip $out/lib/src.zip
 
       # Remove some broken manpages.
       rm -rf $out/lib/openjdk/man/ja*
