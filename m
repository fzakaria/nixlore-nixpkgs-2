From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deprecated: remove unused tox dependency
Date: Sat, 04 Sep 2021 23:23:01 +0000
Message-ID: <136729.patch.2837f7a69444@nixpkgs.nixlore.dev>
In-Reply-To: <136729@nixpkgs.nixlore.dev>
References: <136729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136729/commits/2837f7a6944432c7e38365681859635dd81288dc
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deprecated/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index c6e309335289..4cb4805b4ca4 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -1,5 +1,4 @@
-{ lib, fetchPypi, buildPythonPackage,
-  wrapt, pytest, tox }:
+{ lib, fetchPypi, buildPythonPackage, wrapt, pytest }:
 
 buildPythonPackage rec {
   pname = "Deprecated";
