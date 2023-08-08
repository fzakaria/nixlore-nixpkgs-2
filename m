From: "Glenn Pratt" <glennpratt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Correct sdkVendorHash
Date: Tue, 08 Aug 2023 03:36:07 +0000
Message-ID: <247857.patch.e2fd9d6c0498@nixpkgs.nixlore.dev>
In-Reply-To: <247857@nixpkgs.nixlore.dev>
References: <247857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247857/commits/e2fd9d6c0498e3c554dad7a7a4a850aa28ed7b37
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 6e4feb3e01ef..76a5f50f289e 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   version = "3.77.1";
 
   # Used in pulumi-language packages, which inherit this prop
-  sdkVendorHash = "sha256-S8eb2V7ZHhQ0xas+88lwxjL50+22dbyJ0aM60dAtb5k=";
+  sdkVendorHash = "sha256-afgmZmcQXFYKjSLc7FV/LvKyGNgWdVu2cbvD+NuQn10=";
 
   src = fetchFromGitHub {
     owner = pname;
