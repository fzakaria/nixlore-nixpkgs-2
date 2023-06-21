From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgcf: 2.2.14 -> 2.2.18
Date: Wed, 21 Jun 2023 12:57:13 +0000
Message-ID: <238980.patch.ae5c2a5ef814@nixpkgs.nixlore.dev>
In-Reply-To: <238980@nixpkgs.nixlore.dev>
References: <238980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238980/commits/ae5c2a5ef814152091846ab1d9be595489842027
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ViRb3/wgcf/compare/v2.2.14...v2.2.18
---
 pkgs/applications/networking/wgcf/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/wgcf/default.nix b/pkgs/applications/networking/wgcf/default.nix
index 5a9f4b43ce67..3a4e836aca6d 100644
--- a/pkgs/applications/networking/wgcf/default.nix
+++ b/pkgs/applications/networking/wgcf/default.nix
@@ -2,23 +2,23 @@
 
 buildGoModule rec {
   pname = "wgcf";
-  version = "2.2.14";
+  version = "2.2.18";
 
   src = fetchFromGitHub {
     owner = "ViRb3";
-    repo  = pname;
-    rev   = "v${version}";
-    hash  = "sha256-6V4fIoFB0fuCEu1Rj8QWGDNdgystrD/gefjbshvxVsw=";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MTh92TlMQeIMmysQLcdsz45JHGJdOyR4oABjJUPobfE=";
   };
 
   subPackages = ".";
 
-  vendorSha256 = "sha256-NGlV/qcnUlNLvt3uVRdfx+lUDgqAEBEowW9WIHBY+AI=";
+  vendorHash = "sha256-4VOjxGboYO00tJ17LNAYXiKQVUSUoveEYG/L+idYY6s=";
 
   meta = with lib; {
     description = "Cross-platform, unofficial CLI for Cloudflare Warp";
-    homepage    = "https://github.com/ViRb3/wgcf";
-    license     = licenses.mit;
+    homepage = "https://github.com/ViRb3/wgcf";
+    license = licenses.mit;
     maintainers = with maintainers; [ yureien ];
   };
 }
