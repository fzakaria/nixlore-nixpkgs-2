From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.inotify: darwin build fix
Date: Tue, 11 Jul 2023 21:09:51 +0000
Message-ID: <242927.patch.19af7bf09d34@nixpkgs.nixlore.dev>
In-Reply-To: <242927@nixpkgs.nixlore.dev>
References: <242927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242927/commits/19af7bf09d3451cf89d89ae9455a9c93a713ef8f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/inotify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
index 4296df1d81ba..6d90b83ac60d 100644
--- a/pkgs/development/php-packages/inotify/default.nix
+++ b/pkgs/development/php-packages/inotify/default.nix
@@ -11,7 +11,7 @@ buildPecl {
   doCheck = true;
 
   meta = {
-    description = "Inotify bindings for PHP";
+    description = "Inotify bindings for PHPxxx";
     homepage = "https://github.com/arnaud-lb/php-inotify";
     license = lib.licenses.php301;
     maintainers = lib.teams.php.members;
