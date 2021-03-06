From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-telegram-bot/default.nix
Date: Sat, 06 Mar 2021 20:03:52 +0000
Message-ID: <115287.patch.5bc65364b9e1@nixpkgs.nixlore.dev>
In-Reply-To: <115287@nixpkgs.nixlore.dev>
References: <115287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115287/commits/5bc65364b9e1d6e9b25745cdf7adff96d56a317c
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-telegram-bot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index e22591db85d5..27276e0619cd 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   # --with-upstream-urllib3 is not working properly
   postPatch = ''
-    rm -rf telegram/vendor
+    rm -r telegram/vendor
 
     substituteInPlace requirements.txt \
       --replace 'APScheduler==3.6.3' 'APScheduler'
