From: "Pavel Zolotarevskiy" <contact@flexagoon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hover: remove myself from maintainers
Date: Tue, 04 Oct 2022 20:37:27 +0000
Message-ID: <194482.patch.94eb56b8da75@nixpkgs.nixlore.dev>
In-Reply-To: <194482@nixpkgs.nixlore.dev>
References: <194482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194482/commits/94eb56b8da7503d7cdd8e22d0d3be19d1c165d7a
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hover/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
index 388525db6de5..f42bd44c50e2 100644
--- a/pkgs/development/tools/hover/default.nix
+++ b/pkgs/development/tools/hover/default.nix
@@ -41,7 +41,7 @@ let
       homepage = "https://github.com/go-flutter-desktop/hover";
       license = licenses.bsd3;
       platforms = platforms.linux;
-      maintainers = with maintainers; [ ericdallo flexagoon ];
+      maintainers = with maintainers; [ ericdallo ];
     };
 
     subPackages = [ "." ];
