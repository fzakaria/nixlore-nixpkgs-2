From: "Ian M. Jones" <ian@ianmjones.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: 2.0.0-beta.43 -> 2.0.0-beta.44.2
Date: Sat, 20 Aug 2022 13:06:17 +0000
Message-ID: <187598.patch.a9a7c1e3d9e3@nixpkgs.nixlore.dev>
In-Reply-To: <187598@nixpkgs.nixlore.dev>
References: <187598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187598/commits/a9a7c1e3d9e320fc41a3583516bfe34cde45c6fb
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wails/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
index 97848a72d122..ba525b7308b1 100644
--- a/pkgs/development/tools/wails/default.nix
+++ b/pkgs/development/tools/wails/default.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "wails";
-  version = "2.0.0-beta.43";
+  version = "2.0.0-beta.44.2";
 
   src = fetchFromGitHub {
     owner = "wailsapp";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-IX60xXU1sV39EI2nC/oL+s/RfE0apSJ2nMza6Av864I=";
+    sha256 = "sha256-RBl/RlNxowKrtLRSMK8KW9vEB58XPK455nqC6Urfdpk=";
   } + "/v2";
 
   vendorSha256 = "sha256-KB6fzyeeHCl164ZnDIy9auUC7Qzm8rVMo3XxXbeYCgY=";
