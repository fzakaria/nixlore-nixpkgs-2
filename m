From: "Claas Augner" <github@caugner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.psysh: remove caugner from maintainers
Date: Sun, 06 Mar 2022 17:43:39 +0000
Message-ID: <163039.patch.f5e979a8a62d@nixpkgs.nixlore.dev>
In-Reply-To: <163039@nixpkgs.nixlore.dev>
References: <163039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163039/commits/f5e979a8a62d66cd850b02d560b8a8dd3ebc54df
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/psysh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
index a9a5a007d94d..9e824ea96269 100644
--- a/pkgs/development/php-packages/psysh/default.nix
+++ b/pkgs/development/php-packages/psysh/default.nix
@@ -26,6 +26,6 @@ mkDerivation {
     description = "PsySH is a runtime developer console, interactive debugger and REPL for PHP.";
     license = licenses.mit;
     homepage = "https://psysh.org/";
-    maintainers = with maintainers; [ caugner ] ++ teams.php.members;
+    maintainers = teams.php.members;
   };
 }
