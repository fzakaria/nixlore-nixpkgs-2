From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python310Packages.flask: add changelog to meta
Date: Fri, 24 Feb 2023 13:08:13 +0000
Message-ID: <218018.patch.aa83d15430fc@nixpkgs.nixlore.dev>
In-Reply-To: <218018@nixpkgs.nixlore.dev>
References: <218018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218018/commits/aa83d15430fc3bde060179029214bf376d8ff080
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index 3f0415d86dd4..679b735b7fef 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -46,6 +46,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://flask.palletsprojects.com/";
+    changelog = "https://github.com/pallets/flask/blob/${version}/CHANGES.rst";
     description = "The Python micro framework for building web applications";
     longDescription = ''
       Flask is a lightweight WSGI web application framework. It is
