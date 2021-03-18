From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/mplfinance/default.nix
Date: Thu, 18 Mar 2021 09:57:24 +0000
Message-ID: <116728.patch.5f9ad579a423@nixpkgs.nixlore.dev>
In-Reply-To: <116728@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728/commits/5f9ad579a4230934c5f5307f91e1ee4199e59452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mplfinance/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
index 16b67d5c2a39..7d3e59208b64 100644
--- a/pkgs/development/python-modules/mplfinance/default.nix
+++ b/pkgs/development/python-modules/mplfinance/default.nix
@@ -12,8 +12,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ matplotlib pandas ];
 
   meta = with lib; {
-    description =
-      "Matplotlib utilities for the visualization, and visual analysis, of financial data";
+    description = "Matplotlib utilities for the visualization, and visual analysis, of financial data";
     homepage = "https://github.com/matplotlib/mplfinance";
     license = [ licenses.bsd3 ];
     maintainers = [ maintainers.ehmry ];
