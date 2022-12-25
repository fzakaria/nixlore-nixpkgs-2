From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.telegraph: 2.1.0 -> 2.2.0
Date: Sun, 25 Dec 2022 20:43:54 +0000
Message-ID: <207732.patch.e3337a6055e6@nixpkgs.nixlore.dev>
In-Reply-To: <207732@nixpkgs.nixlore.dev>
References: <207732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207732/commits/e3337a6055e6b2c30fd83d5884c81e0b6fdce230
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telegraph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
index a27db889c887..d4e4331ff29d 100644
--- a/pkgs/development/python-modules/telegraph/default.nix
+++ b/pkgs/development/python-modules/telegraph/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "telegraph";
-  version = "2.1.0";
+  version = "2.2.0";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     repo = "telegraph";
     owner = "python273";
-    sha256 = "ChlQJu4kHkXUf4gOtW5HS+ThP3eQL7LsyANeS/10pLo=";
-    rev = "da629de7c00c3b8b0c7ab8ef4bf23caf419a3c6c";
+    sha256 = "sha256-xARX8lSOftNVYY4InR5vU4OiguCJJJZv/W76G9eLgNY=";
+    rev = "refs/tags/v${version}";
   };
 
   checkInputs = [ pytestCheckHook ];
