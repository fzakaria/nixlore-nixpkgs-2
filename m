From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] femtolisp: add meta.mainProgram
Date: Tue, 05 Sep 2023 20:14:58 +0000
Message-ID: <253508.patch.3e185fa73a9d@nixpkgs.nixlore.dev>
In-Reply-To: <253508@nixpkgs.nixlore.dev>
References: <253508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253508/commits/3e185fa73a9d99b42cc69c2565237f866647fab7
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/femtolisp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/femtolisp/default.nix b/pkgs/development/interpreters/femtolisp/default.nix
index 06a4f635b3a6b..ecd3bc1f8fd72 100644
--- a/pkgs/development/interpreters/femtolisp/default.nix
+++ b/pkgs/development/interpreters/femtolisp/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ moody ];
     broken = stdenv.isDarwin;
     platforms = lib.platforms.unix;
+    mainProgram = "flisp";
   };
 }
