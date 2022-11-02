From: "Georges Dubus" <georges.dubus@micropsi-industries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloud-init: remove madjar from maintainers
Date: Wed, 02 Nov 2022 09:51:59 +0000
Message-ID: <199138.patch.cfdce3b542b4@nixpkgs.nixlore.dev>
In-Reply-To: <199138@nixpkgs.nixlore.dev>
References: <199138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199138/commits/cfdce3b542b484ab57bd9eaf85bca51809a9e188
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/cloud-init/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
index ed12f8101362..6a2d0fcdda70 100644
--- a/pkgs/tools/virtualization/cloud-init/default.nix
+++ b/pkgs/tools/virtualization/cloud-init/default.nix
@@ -118,7 +118,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://cloudinit.readthedocs.org";
     description = "Provides configuration and customization of cloud instance";
     license = with licenses; [ asl20 gpl3Plus ];
-    maintainers = with maintainers; [ madjar phile314 illustris ];
+    maintainers = with maintainers; [ phile314 illustris ];
     platforms = platforms.all;
   };
 }
