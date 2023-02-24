From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.flask-autoindex: add pythonImportsCheck
Date: Fri, 24 Feb 2023 10:42:37 +0000
Message-ID: <218001.patch.1f5555d0c4fe@nixpkgs.nixlore.dev>
In-Reply-To: <218001@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001/commits/1f5555d0c4fe58d623e9d2ef5644f7a20ae3f831
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-autoindex/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
index ee6259d1e901..bba2d7a07fd2 100644
--- a/pkgs/development/python-modules/flask-autoindex/default.nix
+++ b/pkgs/development/python-modules/flask-autoindex/default.nix
@@ -26,6 +26,10 @@ buildPythonPackage rec {
     pathlib
   ];
 
+  pythonImportsCheck = [
+    "flask_autoindex"
+  ];
+
   meta = with lib; {
     description = "The mod_autoindex for Flask";
     longDescription = ''
