From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] checkov: 2.0.649 -> 2.0.654
Date: Tue, 14 Dec 2021 12:37:09 +0000
Message-ID: <150668.patch.f20d49bed803@nixpkgs.nixlore.dev>
In-Reply-To: <150668@nixpkgs.nixlore.dev>
References: <150668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150668/commits/f20d49bed8036a299b1214339ecc6792e54d1d07
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 9d5e12a2c2b4..4dab976a2780 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -46,13 +46,13 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "checkov";
-  version = "2.0.649";
+  version = "2.0.654";
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = pname;
     rev = version;
-    sha256 = "sha256-dEDe1+mQFjfHsctiIrD6wsU4GFqI1tcOz+gXnkDtYVE=";
+    sha256 = "sha256-rgR5iYRKdO4Pfi1Ful6CRFlbCOeZqjuWZVhiXcXSLtU=";
   };
 
   nativeBuildInputs = with py.pkgs; [
