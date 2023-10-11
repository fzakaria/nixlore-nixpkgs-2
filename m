From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aliyun-cli: 3.0.182 -> 3.0.183
Date: Wed, 11 Oct 2023 12:20:20 +0000
Message-ID: <260426.patch.f280b9c8c12b@nixpkgs.nixlore.dev>
In-Reply-To: <260426@nixpkgs.nixlore.dev>
References: <260426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260426/commits/f280b9c8c12bd08a514f4594c2d6227e5abdcdcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aliyun/aliyun-cli/compare/v3.0.182...v3.0.183

Changelog: https://github.com/aliyun/aliyun-cli/releases/tag/v3.0.183
---
 pkgs/tools/admin/aliyun-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/aliyun-cli/default.nix b/pkgs/tools/admin/aliyun-cli/default.nix
index b254b6918c75..2ea53b75d83b 100644
--- a/pkgs/tools/admin/aliyun-cli/default.nix
+++ b/pkgs/tools/admin/aliyun-cli/default.nix
@@ -2,14 +2,14 @@
 
 buildGoModule rec {
   pname = "aliyun-cli";
-  version = "3.0.182";
+  version = "3.0.183";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "aliyun";
     repo = pname;
     fetchSubmodules = true;
-    sha256 = "sha256-xnSOJudLIKq8NMBV36IN7dzi6Ynd6BpnpBQR9Vxz0VI=";
+    sha256 = "sha256-L00vQTuY4m5vGqu09FyOdM/XOIMyLZG/BSj8dktEa40=";
   };
 
   vendorHash = "sha256-S8Nthnr3wASvRyZS5UTHILPnUA+FeZJEwIvT0O39U3I=";
