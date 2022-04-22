From: "Shyim" <6224096+shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php: remove whitespace
Date: Fri, 22 Apr 2022 08:17:47 +0000
Message-ID: <169728.patch.994b6400c883@nixpkgs.nixlore.dev>
In-Reply-To: <169728@nixpkgs.nixlore.dev>
References: <169728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169728/commits/994b6400c883bb13485685da06e4893289126f90
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 18731eda8413..3debeba329a9 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -176,7 +176,7 @@ let
               if test -e $out/bin/phpdbg; then
                 wrapProgram $out/bin/phpdbg --set PHP_INI_SCAN_DIR $out/lib
               fi
-              
+
               if test -e $out/bin/php-cgi; then
                 wrapProgram $out/bin/php-cgi --set PHP_INI_SCAN_DIR $out/lib
               fi
