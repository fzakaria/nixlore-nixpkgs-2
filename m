From: "Jonathan Strickland" <djanatyn@zubkoland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snowmachine: fix importCheck
Date: Fri, 04 Dec 2020 16:34:56 +0000
Message-ID: <105895.patch.6a3c77774b4c@nixpkgs.nixlore.dev>
In-Reply-To: <105895@nixpkgs.nixlore.dev>
References: <105895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105895/commits/6a3c77774b4c29f9b238a565de8c2d88c2ae4711
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/snowmachine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/snowmachine/default.nix b/pkgs/applications/snowmachine/default.nix
index 01c8d050fdc7..2e05fe0c6439 100644
--- a/pkgs/applications/snowmachine/default.nix
+++ b/pkgs/applications/snowmachine/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ click colorama ];
 
   doCheck = false;
-  pythonImportsCheck = [ "click" "colorama" ];
+  pythonImportsCheck = [ "snowmachine" ];
 
   meta = with lib; {
     description = "A python script that will make your terminal snow";
