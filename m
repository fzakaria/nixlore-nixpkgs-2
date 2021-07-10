From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.setuptools: 54.2.0 -> 56.2.0
Date: Sat, 10 Jul 2021 01:40:04 +0000
Message-ID: <129810.patch.b64654c76198@nixpkgs.nixlore.dev>
In-Reply-To: <129810@nixpkgs.nixlore.dev>
References: <129810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129810/commits/b64654c7619810b8bbc61cd6df4f41f7470636d5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 0e144c5b0090..0e67b9bf084c 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -14,7 +14,7 @@
 
 let
   pname = "setuptools";
-  version = "54.2.0";
+  version = "56.2.0";
 
   bootstrap = fetchurl {
     url = "https://raw.githubusercontent.com/pypa/setuptools/v52.0.0/bootstrap.py";
@@ -29,7 +29,7 @@ let
       owner = "pypa";
       repo = pname;
       rev = "v${version}";
-      sha256 = "sha256-ZHJZiwlWLHP4vf2TLwj/DYB9wjbRp0apVmmjsKCLPq0=";
+      sha256 = "02mynrprzzwhifik7v27n6ymz2lbd2nvrsg5fcrgc80pfi3jr62b";
       name = "${pname}-${version}-source";
     };
 
