From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: add `meta.mainProgram`
Date: Fri, 10 Feb 2023 08:58:22 +0000
Message-ID: <215657.patch.30c5ca67d7e2@nixpkgs.nixlore.dev>
In-Reply-To: <215657@nixpkgs.nixlore.dev>
References: <215657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215657/commits/30c5ca67d7e28cfc747616c6f58c03f59a120a1d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a344af4c2404f701da6e29792478b2688b22f2fa)
---
 pkgs/development/interpreters/php/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 96ba56e00b92..9b2909ebf786 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -316,6 +316,7 @@ let
             description = "An HTML-embedded scripting language";
             homepage = "https://www.php.net/";
             license = licenses.php301;
+            mainProgram = "php";
             maintainers = teams.php.members;
             platforms = platforms.all;
             outputsToInstall = [ "out" "dev" ];
