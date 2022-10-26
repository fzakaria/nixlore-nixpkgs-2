From: "gp2112" <me@guip.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.telegraph: 2.1.0 -> 2.2.0
Date: Wed, 26 Oct 2022 23:45:46 +0000
Message-ID: <197990.patch.bc7ebd095e4f@nixpkgs.nixlore.dev>
In-Reply-To: <197990@nixpkgs.nixlore.dev>
References: <197990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197990/commits/bc7ebd095e4fd7de528e40a0e1311bff89c674ee
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telegraph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
index a27db889c887..fd0bab3514ae 100644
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
+    sha256 = "xARX8lSOftNVYY4InR5vU4OiguCJJJZv/W76G9eLgNY=";
+    rev = "v${version}";
   };
 
   checkInputs = [ pytestCheckHook ];
