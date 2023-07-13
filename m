From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flask-openid: drop disabled = !isPy3k after Python 2 EOL
Date: Thu, 13 Jul 2023 22:46:11 +0000
Message-ID: <243353.patch.c0ee34daa3c9@nixpkgs.nixlore.dev>
In-Reply-To: <243353@nixpkgs.nixlore.dev>
References: <243353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243353/commits/c0ee34daa3c9afb1e319183a1de792f11725ceb8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-openid/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-openid/default.nix b/pkgs/development/python-modules/flask-openid/default.nix
index a68ad000ecb9..748e2fbe2bd9 100644
--- a/pkgs/development/python-modules/flask-openid/default.nix
+++ b/pkgs/development/python-modules/flask-openid/default.nix
@@ -9,7 +9,6 @@
 buildPythonPackage rec {
   pname = "flask-openid";
   version = "1.3.0";
-  disabled = !isPy3k;
 
   src = fetchPypi {
     pname = "Flask-OpenID";
