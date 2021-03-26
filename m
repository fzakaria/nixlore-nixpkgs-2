From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/all-packages.nix
Date: Fri, 26 Mar 2021 23:01:13 +0000
Message-ID: <117731.patch.443e02269ce3@nixpkgs.nixlore.dev>
In-Reply-To: <117731@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731/commits/443e02269ce33da8f57ebaf95db2b3c241a04894
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2ffcadd3a83..377bc64cc2f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29925,7 +29925,7 @@ in
     callPackage ../applications/networking/cluster/terraform-providers {}
   );
 
-  terraforming = callPackage ../applications/networking/cluster/terraforming {};
+  terraforming = callPackage ../applications/networking/cluster/terraforming { };
 
   terraform-compliance = python3Packages.callPackage ../applications/networking/cluster/terraform-compliance {};
 
