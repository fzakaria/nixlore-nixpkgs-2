From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.opower: 0.0.20 -> 0.0.26
Date: Fri, 11 Aug 2023 21:25:39 +0000
Message-ID: <248591.patch.4436e0b7b499@nixpkgs.nixlore.dev>
In-Reply-To: <248591@nixpkgs.nixlore.dev>
References: <248591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248591/commits/4436e0b7b499343d878d6f495a2fac1332a829db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: tronikos/opower@refs/tags/v0.0.20...v0.0.26

Changelog: https://github.com/tronikos/opower/releases/tag/v0.0.26
---
 pkgs/development/python-modules/opower/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index dc9b5c1d9c5f..226c506300f8 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Module for getting historical and forecasted usage/cost from utilities that use opower.com";
     homepage = "https://github.com/tronikos/opower";
+    changelog = "https://github.com/tronikos/opower/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
