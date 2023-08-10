From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: set mainProgram
Date: Thu, 10 Aug 2023 06:02:07 +0000
Message-ID: <248292.patch.8f35d08badc9@nixpkgs.nixlore.dev>
In-Reply-To: <248292@nixpkgs.nixlore.dev>
References: <248292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248292/commits/8f35d08badc9c026e6ec97c34ce32e861996ec93
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 1a2ecf371586..47d43e60d0da 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -54,6 +54,7 @@ let
         homepage = "https://www.terraform.io/";
         changelog = "https://github.com/hashicorp/terraform/blob/v${version}/CHANGELOG.md";
         license = licenses.mpl20;
+        mainProgram = "terraform";
         maintainers = with maintainers; [
           Chili-Man
           babariviere
