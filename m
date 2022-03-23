From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.urwid: update homepage, remove old meta.repositories.git
Date: Wed, 23 Mar 2022 08:35:55 +0000
Message-ID: <165409.patch.e0969b44bf7e@nixpkgs.nixlore.dev>
In-Reply-To: <165409@nixpkgs.nixlore.dev>
References: <165409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165409/commits/e0969b44bf7ea4be5b6dae5cf9cca29747794a49
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index 7dcc56d9f6e8..dc46993af478 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -21,8 +21,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "A full-featured console (xterm et al.) user interface library";
-    homepage = "https://excess.org/urwid";
-    repositories.git = "git://github.com/wardi/urwid.git";
+    homepage = "https://urwid.org/";
     license = licenses.lgpl21;
     maintainers = with maintainers; [ ];
   };
