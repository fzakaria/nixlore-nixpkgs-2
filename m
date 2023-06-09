From: "rayanpiro" <46218596+rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update pkgs/development/python-modules/dagger-io/default.nix
Date: Fri, 09 Jun 2023 20:12:49 +0000
Message-ID: <236916.patch.2a1b7c7a369f@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/2a1b7c7a369f9d5aa8feac86766fe1ab68c2f097
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/dagger-io/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
index a819bba9f39f..6987e3348ec5 100644
--- a/pkgs/development/python-modules/dagger-io/default.nix
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -55,7 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/dagger/dagger";
     changelog = "https://github.com/dagger/dagger/releases/tag/v${version}";
     license = licenses.asl20 ;
-    # Just commented until I got into maintainers-list.
-    # maintainers = with maintainers; [ rayanpiro ];
+    maintainers = with maintainers; [ rayanpiro ];
   };
 }
