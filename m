From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: remove self (aneeshusa) as maintainer
Date: Tue, 29 Sep 2020 04:43:07 +0000
Message-ID: <99060.patch.5af0275c3a66@nixpkgs.nixlore.dev>
In-Reply-To: <99060@nixpkgs.nixlore.dev>
References: <99060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99060/commits/5af0275c3a6614e8b2de98a86865610650e380c5
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use Salt.
---
 nixos/modules/services/admin/salt/master.nix | 2 --
 pkgs/tools/admin/salt/default.nix            | 1 -
 2 files changed, 3 deletions(-)

diff --git a/nixos/modules/services/admin/salt/master.nix b/nixos/modules/services/admin/salt/master.nix
index c6b1b0cc0bd8..a7c656834901 100644
--- a/nixos/modules/services/admin/salt/master.nix
+++ b/nixos/modules/services/admin/salt/master.nix
@@ -58,6 +58,4 @@ in
       ];
     };
   };
-
-  meta.maintainers = with lib.maintainers; [ aneeshusa ];
 }
diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 83b69b12fea1..b7f688432614 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -41,7 +41,6 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://saltstack.com/";
     description = "Portable, distributed, remote execution and configuration management system";
-    maintainers = with maintainers; [ aneeshusa ];
     license = licenses.asl20;
   };
 }
