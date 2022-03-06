From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] wxpython: update meta.license
Date: Sun, 06 Mar 2022 23:21:56 +0000
Message-ID: <163077.patch.516af0426fe3@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/516af0426fe359ab6c6203d68b5d290467a1b203
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wxWindows` is a legacy license identifier ;
use `LGPL-2.0-or-later` WITH `WxWindows-exception-3.1` instead.
---
 pkgs/development/python-modules/wxPython/4.0.nix | 2 +-
 pkgs/development/python-modules/wxPython/4.1.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
index 3a86ef4c6390..e2285aee4aea 100644
--- a/pkgs/development/python-modules/wxPython/4.0.nix
+++ b/pkgs/development/python-modules/wxPython/4.0.nix
@@ -73,7 +73,7 @@ buildPythonPackage rec {
   meta = {
     description = "Cross platform GUI toolkit for Python, Phoenix version";
     homepage = "http://wxpython.org/";
-    license = lib.licenses.wxWindows;
+    license = with lib.licenses; [ lgpl2Plus /* WITH */ wx-exception ];
   };
 
 }
diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
index 71f8b2847e3b..4a30054d1f45 100644
--- a/pkgs/development/python-modules/wxPython/4.1.nix
+++ b/pkgs/development/python-modules/wxPython/4.1.nix
@@ -94,7 +94,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Cross platform GUI toolkit for Python, Phoenix version";
     homepage = "http://wxpython.org/";
-    license = licenses.wxWindows;
+    license = with licenses; [ lgpl2Plus /* WITH */ wx-exception ];
     maintainers = with maintainers; [ tfmoraes ];
   };
 }
