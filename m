From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkov: 2.1.25 -> 2.1.33
Date: Mon, 04 Jul 2022 09:38:15 +0000
Message-ID: <180094.patch.31315e10942d@nixpkgs.nixlore.dev>
In-Reply-To: <180094@nixpkgs.nixlore.dev>
References: <180094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180094/commits/31315e10942dc9b3a3bb6ba2e9e5e8de8e61424e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index bcf771aff477..ece9a6b271a3 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -32,14 +32,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "checkov";
-  version = "2.1.25";
+  version = "2.1.33";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = pname;
     rev = version;
-    hash = "sha256-LSGMz5W6EJiSkK2l0uybQDT3+GAd+skwcnmenzqsVvU=";
+    hash = "sha256-JphK3jNxBdLbaocLdGubTc0YqroEIbAeldG0/VXizDU=";
   };
 
   nativeBuildInputs = with py.pkgs; [
