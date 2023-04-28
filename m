From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.authheaders: add pythonImportsCheck
Date: Fri, 28 Apr 2023 08:02:35 +0000
Message-ID: <228672.patch.2884a9a8a899@nixpkgs.nixlore.dev>
In-Reply-To: <228672@nixpkgs.nixlore.dev>
References: <228672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228672/commits/2884a9a8a899ff8c1d88ce83596fa32020249ccb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authheaders/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
index b70078d41678..43d043cf26ce 100644
--- a/pkgs/development/python-modules/authheaders/default.nix
+++ b/pkgs/development/python-modules/authheaders/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage rec {
     publicsuffix2
   ];
 
+  pythonImportsCheck = [
+    "authheaders"
+  ];
+
   meta = with lib; {
     description = "Python library for the generation of email authentication headers";
     homepage = "https://github.com/ValiMail/authentication-headers";
