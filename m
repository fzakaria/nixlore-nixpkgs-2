From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/terragrunt/default.nix
Date: Mon, 01 Feb 2021 16:39:24 +0000
Message-ID: <111586.patch.456f29a5e17e@nixpkgs.nixlore.dev>
In-Reply-To: <111586@nixpkgs.nixlore.dev>
References: <111586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111586/commits/456f29a5e17e3654477d3254309010f2f858ef8c
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terragrunt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terragrunt/default.nix b/pkgs/applications/networking/cluster/terragrunt/default.nix
index d4d57e54c638..ce8397ccca28 100644
--- a/pkgs/applications/networking/cluster/terragrunt/default.nix
+++ b/pkgs/applications/networking/cluster/terragrunt/default.nix
@@ -28,6 +28,5 @@ buildGoModule rec {
     description = "A thin wrapper for Terraform that supports locking for Terraform state and enforces best practices";
     license = licenses.mit;
     maintainers = with maintainers; [ peterhoeg jk ];
-    platforms = platforms.all;
   };
 }
