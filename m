From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.inotify-simple: add pythonImportsCheck
Date: Tue, 27 Jul 2021 01:11:59 +0000
Message-ID: <131631.patch.c3bb3004f5c1@nixpkgs.nixlore.dev>
In-Reply-To: <131631@nixpkgs.nixlore.dev>
References: <131631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131631/commits/c3bb3004f5c165539d279ae32cc257f38fe0a3f2
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inotify-simple/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/inotify-simple/default.nix b/pkgs/development/python-modules/inotify-simple/default.nix
index 1285cd7bccb8..d33b6e2c9c22 100644
--- a/pkgs/development/python-modules/inotify-simple/default.nix
+++ b/pkgs/development/python-modules/inotify-simple/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage rec {
 
   # The package has no tests
   doCheck = false;
+  
+  pythonImportsCheck = [ "inotify_simple" ];
 
   meta = with lib; {
     description = "A simple Python wrapper around inotify";
