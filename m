From: "Sebastian Krohn" <seb@ds.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exoscale-cli: remove myself from maintainers
Date: Fri, 08 Jul 2022 10:53:54 +0000
Message-ID: <180688.patch.94348d6854cd@nixpkgs.nixlore.dev>
In-Reply-To: <180688@nixpkgs.nixlore.dev>
References: <180688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180688/commits/94348d6854cd7bafcb22c1d5fd4d875b53c6c07f
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/exoscale-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/exoscale-cli/default.nix b/pkgs/tools/admin/exoscale-cli/default.nix
index 04d3d5a075a2..d4fb00485443 100644
--- a/pkgs/tools/admin/exoscale-cli/default.nix
+++ b/pkgs/tools/admin/exoscale-cli/default.nix
@@ -40,7 +40,7 @@ buildGoModule rec {
     description = "Command-line tool for everything at Exoscale: compute, storage, dns";
     homepage = "https://github.com/exoscale/cli";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dramaturg viraptor ];
+    maintainers = with lib.maintainers; [ viraptor ];
     mainProgram = "exo";
   };
 }
