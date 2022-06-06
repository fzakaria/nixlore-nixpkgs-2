From: "Tomislav Markovski" <tmarkovski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trinsic-cli 1.5.0
Date: Mon, 06 Jun 2022 15:46:43 +0000
Message-ID: <176567.patch.02437f472973@nixpkgs.nixlore.dev>
In-Reply-To: <176567@nixpkgs.nixlore.dev>
References: <176567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176567/commits/02437f47297327e6282e66085492e26847b4fd31
X-GitHub-Login: tmarkovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/trinsic-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
index d6e6d6f100c5..1e338767486e 100644
--- a/pkgs/tools/admin/trinsic-cli/default.nix
+++ b/pkgs/tools/admin/trinsic-cli/default.nix
@@ -2,11 +2,11 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "trinsic-cli";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "https://github.com/trinsic-id/sdk/releases/download/v${version}/trinsic-cli-vendor-${version}.tar.gz";
-    sha256 = "sha256-Dxmjbd1Q2JNeET22Fte7bygd+oH3ZfovRTJh5xforuw=";
+    sha256 = "028798865497919895e95da4368017b5eb342254ec9d3d592d0e14243fde744e";
   };
 
   cargoVendorDir = "vendor";
