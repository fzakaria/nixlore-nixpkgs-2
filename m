From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.flask-autoindex: update homepage and add changelog
Date: Fri, 24 Feb 2023 10:42:38 +0000
Message-ID: <218001.patch.5bf951f9f86d@nixpkgs.nixlore.dev>
In-Reply-To: <218001@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001/commits/5bf951f9f86d41204c5de2c77268a875ab58f9ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-autoindex/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
index bba2d7a07fd2..d770ce55c8c8 100644
--- a/pkgs/development/python-modules/flask-autoindex/default.nix
+++ b/pkgs/development/python-modules/flask-autoindex/default.nix
@@ -36,8 +36,9 @@ buildPythonPackage rec {
       Flask-AutoIndex generates an index page for your Flask application automatically.
       The result is just like mod_autoindex, but the look is more awesome!
     '';
+    homepage = "https://flask-autoindex.readthedocs.io/";
+    changelog = "https://github.com/general03/flask-autoindex/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = teams.sage.members;
-    homepage = "https://pythonhosted.org/Flask-AutoIndex/";
   };
 }
