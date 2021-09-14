From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ml-collections: add pythonImportsCheck
Date: Tue, 14 Sep 2021 08:08:51 +0000
Message-ID: <137768.patch.33ecbddd2e9c@nixpkgs.nixlore.dev>
In-Reply-To: <137768@nixpkgs.nixlore.dev>
References: <137768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137768/commits/33ecbddd2e9c75b9b04ccdf2faf6a95759804172
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ml-collections/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
index 01adb5e79e7a..7fd937e6fce9 100644
--- a/pkgs/development/python-modules/ml-collections/default.nix
+++ b/pkgs/development/python-modules/ml-collections/default.nix
@@ -42,6 +42,8 @@ buildPythonPackage rec {
   # nix-build environment, eg. re module names and __file__ attributes.
   doCheck = false;
 
+  pythonImportsCheck = [ "ml_collections" ];
+
   meta = with lib; {
     description = "ML Collections is a library of Python collections designed for ML usecases.";
     homepage = "https://github.com/google/ml_collections";
