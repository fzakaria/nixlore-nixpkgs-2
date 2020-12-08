From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flask-appbuilder: fix flask-babel dep
Date: Tue, 08 Dec 2020 18:04:14 +0000
Message-ID: <106369.patch.596d44e94ba2@nixpkgs.nixlore.dev>
In-Reply-To: <106369@nixpkgs.nixlore.dev>
References: <106369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106369/commits/596d44e94ba2e3a104fdd7a96e84b35d1859c759
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-appbuilder/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
index 5119d3c39ac1..60dc18a98779 100644
--- a/pkgs/development/python-modules/flask-appbuilder/default.nix
+++ b/pkgs/development/python-modules/flask-appbuilder/default.nix
@@ -67,7 +67,8 @@ buildPythonPackage rec {
       --replace "PyJWT>=1.7.1" "PyJWT" \
       --replace "Flask-SQLAlchemy>=2.4, <3" "Flask-SQLAlchemy" \
       --replace "Flask-JWT-Extended>=3.18, <4" "Flask-JWT-Extended" \
-      --replace "Flask-Login>=0.3, <0.5" "Flask-Login"
+      --replace "Flask-Login>=0.3, <0.5" "Flask-Login" \
+      --replace "Flask-Babel>=1, <2" "Flask-Babel"
   '';
 
   # majority of tests require network access or mongo
