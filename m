From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python310Packages.flask-login: add changelog to meta
Date: Fri, 24 Feb 2023 13:08:20 +0000
Message-ID: <218018.patch.43df675ea328@nixpkgs.nixlore.dev>
In-Reply-To: <218018@nixpkgs.nixlore.dev>
References: <218018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218018/commits/43df675ea328e5ea3ed354e7803b8864248bbe50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-login/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flask-login/default.nix b/pkgs/development/python-modules/flask-login/default.nix
index 61e411f03350..5f46da7b782c 100644
--- a/pkgs/development/python-modules/flask-login/default.nix
+++ b/pkgs/development/python-modules/flask-login/default.nix
@@ -45,6 +45,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "User session management for Flask";
     homepage = "https://github.com/maxcountryman/flask-login";
+    changelog = "https://github.com/maxcountryman/flask-login/blob/${version}/CHANGES.md";
     license = licenses.mit;
     maintainers = with maintainers; [ abbradar ];
   };
