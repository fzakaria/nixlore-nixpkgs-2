From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: don't use the flask_login alias
Date: Fri, 21 Oct 2022 06:01:08 +0000
Message-ID: <197024.patch.fca35adf039a@nixpkgs.nixlore.dev>
In-Reply-To: <197024@nixpkgs.nixlore.dev>
References: <197024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197024/commits/fca35adf039a582fc0d7f9b80cbb1150d76b2df5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was somehow forgotten in a11a2a6d18 (PR #196488).
---
 pkgs/servers/calibre-web/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
index 91a5e4fdd1c5..50198b392797 100644
--- a/pkgs/servers/calibre-web/default.nix
+++ b/pkgs/servers/calibre-web/default.nix
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication rec {
     backports_abc
     chardet
     flask-babel
-    flask_login
+    flask-login
     flask_principal
     flask-wtf
     iso-639
