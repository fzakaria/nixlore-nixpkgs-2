From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Update pkgs/development/python-modules/xstatic-font-awesome/default.nix
Date: Mon, 15 Mar 2021 15:12:26 +0000
Message-ID: <116429.patch.9f9b9b105425@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/9f9b9b105425f40af78defb976a166819333e72e
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 pkgs/development/python-modules/xstatic-font-awesome/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-font-awesome/default.nix b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
index 257f962f1dcd..bf30f038e997 100644
--- a/pkgs/development/python-modules/xstatic-font-awesome/default.nix
+++ b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
@@ -4,7 +4,6 @@ buildPythonPackage rec {
   pname = "XStatic-Font-Awesome";
   version = "4.7.0.0";
 
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "e01fb480caaa7c7963dcb3328a4700e631bef6070db0e8b685816d220e685f6c";
