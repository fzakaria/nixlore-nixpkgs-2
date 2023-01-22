From: "rudesome" <26667983+rudesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump azure-data-tables: 12.4.0 -> 12.4.1
Date: Sun, 22 Jan 2023 11:54:13 +0000
Message-ID: <212092.patch.201219fa0bc4@nixpkgs.nixlore.dev>
In-Reply-To: <212092@nixpkgs.nixlore.dev>
References: <212092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212092/commits/201219fa0bc42c3f2d9979c7d7ecc77b0897a9d7
X-GitHub-Login: rudesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
index b1411531abae..f05b0aabecce 100644
--- a/pkgs/tools/admin/azure-cli/python-packages.nix
+++ b/pkgs/tools/admin/azure-cli/python-packages.nix
@@ -111,8 +111,8 @@ let
       azure-batch = overrideAzureMgmtPackage super.azure-batch "13.0.0" "zip"
         "sha256-6Sld5wQE0nbtoN0iU9djl0Oavl2PGMH8oZnEm41q4wo=";
 
-      azure-data-tables = overrideAzureMgmtPackage super.azure-data-tables "12.4.0" "zip"
-        "sha256-3V/I3pHi+JCO+kxkyn9jz4OzBoqbpCYpjeO1QTnpZlw=";
+      azure-data-tables = overrideAzureMgmtPackage super.azure-data-tables "12.4.1" "zip"
+        "sha256-FvEo6PZubKBcB/t4/MxxNJMjHfHYXjPE4lp5yURVhko=";
 
       azure-mgmt-apimanagement = overrideAzureMgmtPackage super.azure-mgmt-apimanagement "3.0.0" "zip"
         "9262f54ed387eb083d8dae66d32a8df35647319b902bd498cdc376f50a12d154";
