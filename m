From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xsel: add meta.mainProgram
Date: Tue, 10 Oct 2023 13:10:20 +0000
Message-ID: <260215.patch.397c1d8909e7@nixpkgs.nixlore.dev>
In-Reply-To: <260215@nixpkgs.nixlore.dev>
References: <260215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260215/commits/397c1d8909e7f609bd86dcbc3d1f1307fbce918b
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/tools/misc/xsel/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
index e886ff331a2a..48c02f4e8b50 100644
--- a/pkgs/tools/misc/xsel/default.nix
+++ b/pkgs/tools/misc/xsel/default.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation {
     license = licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    mainProgram = "xsel";
   };
 }
