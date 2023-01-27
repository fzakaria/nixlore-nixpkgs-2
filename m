From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esphome: 2022.12.4 -> 2022.12.8
Date: Fri, 27 Jan 2023 01:45:57 +0000
Message-ID: <212874.patch.85202c6dfd73@nixpkgs.nixlore.dev>
In-Reply-To: <212874@nixpkgs.nixlore.dev>
References: <212874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212874/commits/85202c6dfd73c9e7e0e857d0acc7e35a348e385e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome/releases/tag/2022.12.5
https://github.com/esphome/esphome/releases/tag/2022.12.6
https://github.com/esphome/esphome/releases/tag/2022.12.7
https://github.com/esphome/esphome/releases/tag/2022.12.8
---
 pkgs/tools/misc/esphome/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index 32494bbfa46b..848a1c1dbb56 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -16,14 +16,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "esphome";
-  version = "2022.12.4";
+  version = "2022.12.8";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-HU4S6U5v0r93z4T6JpclEF6Cw6vy0VoprVyI4Z2Ti7s=";
+    hash = "sha256-VKxCdejQGWLYeNOxa1PCwhdrLilnsYD9UBqj8Sen+OM=";
   };
 
   postPatch = ''
@@ -77,7 +77,6 @@ python.pkgs.buildPythonApplication rec {
     mock
     pytest-asyncio
     pytest-mock
-    pytest-sugar
     pytestCheckHook
   ];
 
