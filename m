From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pylink-square: 0.13.0 -> 0.14.1
Date: Fri, 22 Jul 2022 17:29:37 +0000
Message-ID: <182492.patch.95bf014f8803@nixpkgs.nixlore.dev>
In-Reply-To: <182492@nixpkgs.nixlore.dev>
References: <182492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182492/commits/95bf014f8803e3fd3cb738ad0553bbea109914c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylink-square/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
index 7da521ef48fe..9de892352760 100644
--- a/pkgs/development/python-modules/pylink-square/default.nix
+++ b/pkgs/development/python-modules/pylink-square/default.nix
@@ -11,15 +11,15 @@
 
 buildPythonPackage rec {
   pname = "pylink-square";
-  version = "0.13.0";
+  version = "0.14.1";
 
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "square";
     repo = "pylink";
-    rev = "v${version}";
-    hash = "sha256-SH2oxOlsX5dE8wMXpWPA/rEVrJwxJzizsOiYbwaGjLw=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-eCVNDPXtZAuzGb4ZOnjEmE1pKPOl52xRfZy+ppfxS3g=";
   };
 
   propagatedBuildInputs = [ psutil six future ];
