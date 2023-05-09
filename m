From: "Mike Purvis" <mpurvis@clearpathrobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.build: specify mainProgram
Date: Tue, 09 May 2023 17:59:58 +0000
Message-ID: <230919.patch.2b4d0c0cfbc3@nixpkgs.nixlore.dev>
In-Reply-To: <230919@nixpkgs.nixlore.dev>
References: <230919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230919/commits/2b4d0c0cfbc36b800f5e55e6a2223405272e9b34
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/build/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index 7764889888c6..e7c45afdd317 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -77,6 +77,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    mainProgram = "pyproject-build";
     description = "Simple, correct PEP517 package builder";
     longDescription = ''
       build will invoke the PEP 517 hooks to build a distribution package. It
