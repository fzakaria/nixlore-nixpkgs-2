From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.graphite-web: unmark as broken on aarch64 and darwin
Date: Sun, 29 Jan 2023 12:29:08 +0000
Message-ID: <213357.patch.06080a8ca8f9@nixpkgs.nixlore.dev>
In-Reply-To: <213357@nixpkgs.nixlore.dev>
References: <213357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213357/commits/06080a8ca8f9e0ec055a1980cd1854ec80fc554d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 890bf782f3c059bf9305f12b00507d56fb3e134b)
---
 pkgs/development/python-modules/graphite-web/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index babecf674f26..e602287fc9de 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -80,7 +80,6 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
     description = "Enterprise scalable realtime graphing";
     homepage = "http://graphiteapp.org/";
     license = licenses.asl20;
