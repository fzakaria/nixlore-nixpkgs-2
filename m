From: "Luiz Ferraz" <luiz@lferraz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] turso-cli: 0.85.1 -> 0.85.3
Date: Wed, 27 Sep 2023 10:15:21 +0000
Message-ID: <257627.patch.5492b7e17df1@nixpkgs.nixlore.dev>
In-Reply-To: <257627@nixpkgs.nixlore.dev>
References: <257627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257627/commits/5492b7e17df1e544f8a8cfe5ec16601bcc900d43
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/turso-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
index 650429c38fc5..36376e7c8579 100644
--- a/pkgs/development/tools/turso-cli/default.nix
+++ b/pkgs/development/tools/turso-cli/default.nix
@@ -5,16 +5,16 @@
 }:
 buildGo121Module rec {
   pname = "turso-cli";
-  version = "0.85.1";
+  version = "0.85.3";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso-cli";
     rev = "v${version}";
-    hash = "sha256-3JyAvxIKDVifGNJ5uOiIcaCvZ3U8u1fdvT6Xmvksnzc=";
+    hash = "sha256-dJpHrqPyikkUnE4Un1fGOEJL49U5IiInYeSWmI04r18=";
   };
 
-  vendorHash = "sha256-OiLb+aLZfTLtxNWBJYyyrFXBGbsGKS5rjP+P6RQ94wE=";
+  vendorHash = "sha256-Hv4CacBrRX2YT3AkbNzyWrA9Ex6YMDPrPvezukwMkTE=";
 
   # Build with production code
   tags = ["prod"];
