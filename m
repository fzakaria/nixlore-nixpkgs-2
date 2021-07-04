From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/python-pidfile/default.nix
Date: Sun, 04 Jul 2021 20:55:12 +0000
Message-ID: <129272.patch.b424bbec4117@nixpkgs.nixlore.dev>
In-Reply-To: <129272@nixpkgs.nixlore.dev>
References: <129272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129272/commits/b424bbec4117d93ac4c2bbbbecf3ec6a77da39f7
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-pidfile/default.nix            | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-pidfile/default.nix b/pkgs/development/python-modules/python-pidfile/default.nix
index 234d3074ef5c..7ba39341516e 100644
--- a/pkgs/development/python-modules/python-pidfile/default.nix
+++ b/pkgs/development/python-modules/python-pidfile/default.nix
@@ -1,8 +1,7 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  psutil,
+{ lib
+, buildPythonPackage
+, fetchPypi
+, psutil
 }:
 
 buildPythonPackage rec {
