From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rasterio: update maintainers to geospatial team
Date: Fri, 31 Mar 2023 09:40:19 +0000
Message-ID: <224052.patch.a6d50b71e0e7@nixpkgs.nixlore.dev>
In-Reply-To: <224052@nixpkgs.nixlore.dev>
References: <224052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224052/commits/a6d50b71e0e7e07d0a5bd3e42719e292f663570c
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change approved by previous maintainer in

https://github.com/NixOS/nixpkgs/pull/222224#issuecomment-1491620146
---
 pkgs/development/python-modules/rasterio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
index 16661032fff1..0781ea5338c9 100644
--- a/pkgs/development/python-modules/rasterio/default.nix
+++ b/pkgs/development/python-modules/rasterio/default.nix
@@ -98,6 +98,6 @@ buildPythonPackage rec {
     homepage = "https://rasterio.readthedocs.io/";
     changelog = "https://github.com/rasterio/rasterio/blob/${version}/CHANGES.txt";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ mredaelli ];
+    maintainers = teams.geospatial.members;
   };
 }
