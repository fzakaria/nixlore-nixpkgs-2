From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vpcs: add meta.mainProgram
Date: Thu, 21 Sep 2023 08:49:00 +0000
Message-ID: <256458.patch.a3a6c3c9f3b9@nixpkgs.nixlore.dev>
In-Reply-To: <256458@nixpkgs.nixlore.dev>
References: <256458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256458/commits/a3a6c3c9f3b937423973e7f648b6a3ca1d239a3d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/vpcs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/vpcs/default.nix b/pkgs/applications/virtualization/vpcs/default.nix
index 56ce62225ef8..9623d794b523 100644
--- a/pkgs/applications/virtualization/vpcs/default.nix
+++ b/pkgs/applications/virtualization/vpcs/default.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     license = licenses.bsd2;
     platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "vpcs";
     maintainers = with maintainers; [ anthonyroussel ];
   };
 }
