From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruut: 2.2.3 -> 2.3.0
Date: Thu, 31 Mar 2022 09:40:38 +0000
Message-ID: <166546.patch.8d4b5dce1d92@nixpkgs.nixlore.dev>
In-Reply-To: <166546@nixpkgs.nixlore.dev>
References: <166546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166546/commits/8d4b5dce1d92560b46ce30fd849266b2a1a9efac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gruut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gruut/default.nix b/pkgs/development/python-modules/gruut/default.nix
index 5078c6fdb390..b1735d643adf 100644
--- a/pkgs/development/python-modules/gruut/default.nix
+++ b/pkgs/development/python-modules/gruut/default.nix
@@ -36,14 +36,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gruut";
-  version = "2.2.3";
+  version = "2.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-B5fPUW4YaMzDDXxncfrWwxGdUizuaxnPImNMf1ZZJ/I=";
+    sha256 = "sha256-hIRn7DSyJsISwvc+Cp8LEz6XGKtm0JGRpT5Fa7pHmYw=";
   };
 
   postPatch = ''
