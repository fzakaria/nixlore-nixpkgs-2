From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: remove phile314 as maintainer
Date: Thu, 09 Feb 2023 21:18:09 +0000
Message-ID: <215573.patch.8f972f694f1a@nixpkgs.nixlore.dev>
In-Reply-To: <215573@nixpkgs.nixlore.dev>
References: <215573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215573/commits/8f972f694f1a78401298018a0e00e468192e81a5
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/cloud-init/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
index 40e3bfd5c1bd..97c80ec560cc 100644
--- a/pkgs/tools/virtualization/cloud-init/default.nix
+++ b/pkgs/tools/virtualization/cloud-init/default.nix
@@ -118,7 +118,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://cloudinit.readthedocs.org";
     description = "Provides configuration and customization of cloud instance";
     license = with licenses; [ asl20 gpl3Plus ];
-    maintainers = with maintainers; [ phile314 illustris ];
+    maintainers = with maintainers; [ illustris ];
     platforms = platforms.all;
   };
 }
