From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] etebase: use python39
Date: Sun, 11 Dec 2022 20:44:05 +0000
Message-ID: <205675.patch.dc56e558922f@nixpkgs.nixlore.dev>
In-Reply-To: <205675@nixpkgs.nixlore.dev>
References: <205675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205675/commits/dc56e558922fe7f1bbae87fb8db22515ec994d13
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etebase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
index 7ab397d66993..b88673f838af 100644
--- a/pkgs/development/python-modules/etebase/default.nix
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, buildPythonPackage
+, python39
 , rustPlatform
 , pkg-config
 , rustfmt
@@ -11,7 +11,7 @@
 , msgpack
 }:
 
-buildPythonPackage rec {
+python39.pkgs.buildPythonPackage rec {
   pname = "etebase";
   version = "0.31.6";
 
