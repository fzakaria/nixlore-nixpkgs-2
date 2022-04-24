From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk_9: 9.0.3 -> 9.1.0
Date: Sun, 24 Apr 2022 18:09:48 +0000
Message-ID: <170119.patch.321fce0329ce@nixpkgs.nixlore.dev>
In-Reply-To: <170119@nixpkgs.nixlore.dev>
References: <170119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170119/commits/321fce0329cedd68b4eba12dc918daad76e02504
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcc 10 -> 11 upgrade in 003eb485 did break vtk_9. This upgrade fixes
the build again (although it's not mentioned in the release notes).
---
 pkgs/development/libraries/vtk/9.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
index b95bcb2b8693..24328223158f 100644
--- a/pkgs/development/libraries/vtk/9.x.nix
+++ b/pkgs/development/libraries/vtk/9.x.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  majorVersion = "9.0";
-  minorVersion = "3";
-  sourceSha256 = "vD65Ylsrjb/stgUqKrCR/JFAXeQzOw7GjzMjgVFU7Yo=";
+  majorVersion = "9.1";
+  minorVersion = "0";
+  sourceSha256 = "j+1C9Pjx64CDEHto6qmtcdoHEQFhoxFq2Af0PlylzpY=";
 }
