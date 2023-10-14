From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.flask-paginate: add pythonImportsCheck
Date: Sat, 14 Oct 2023 03:41:47 +0000
Message-ID: <260986.patch.42b9061ce645@nixpkgs.nixlore.dev>
In-Reply-To: <260986@nixpkgs.nixlore.dev>
References: <260986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260986/commits/42b9061ce6457a129394956e895385127249229b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-paginate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flask-paginate/default.nix b/pkgs/development/python-modules/flask-paginate/default.nix
index a09d4f5e3c2b..a924e4a6f51b 100644
--- a/pkgs/development/python-modules/flask-paginate/default.nix
+++ b/pkgs/development/python-modules/flask-paginate/default.nix
@@ -21,6 +21,10 @@ buildPythonPackage rec {
     flask
   ];
 
+  pythonImportsCheck = [
+    "flask_paginate"
+  ];
+
   meta = with lib; {
     description = "Pagination support for Flask";
     homepage = "https://github.com/lixxu/flask-paginate";
