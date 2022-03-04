From: "Aleksander" <42138003+asjur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gitkraken: update aarch64-darwin 8.3.0 > 8.3.2
Date: Fri, 04 Mar 2022 11:57:21 +0000
Message-ID: <162753.patch.402652a12fd7@nixpkgs.nixlore.dev>
In-Reply-To: <162753@nixpkgs.nixlore.dev>
References: <162753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162753/commits/402652a12fd7b927324946e1dd05157556ebec91
X-GitHub-Login: asjur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitkraken/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
index 4554ddc537d1..5dbdfad5a818 100644
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -28,7 +28,7 @@ let
 
     aarch64-darwin = fetchzip {
       url = "https://release.axocdn.com/darwin-arm64/GitKraken-v${version}.zip";
-      sha256 = "sha256-PJ4/R1pHbfoSBHhIyiqcGoE13FSWQapxj4Lq+ZdcYCQ=";
+      sha256 = "0dccipqjb0q0xlm4nc10fxcd1k5v8vwdavvf580wj6xxdafwd6zk";
     };
   };
 
