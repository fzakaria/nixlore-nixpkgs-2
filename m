From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python310Packages.napari-console: add pythonImportsCheck
Date: Fri, 24 Feb 2023 20:33:27 +0000
Message-ID: <218077.patch.9ede7bf57b19@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/9ede7bf57b1975b9d18d5edb3fb49d1c01a5214f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari-console/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index e43d48fb4be8..8d864153e7aa 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -42,6 +42,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "napari_console"
+  ];
+
   meta = with lib; {
     description = "A plugin that adds a console to napari";
     homepage = "https://github.com/napari/napari-console";
