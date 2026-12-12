From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolt: 2.7.8 -> 2.8.3
Date: Sat, 12 Dec 2026 23:53:52 +0000
Message-ID: <601605.patch.5bc4c22703e7@nixpkgs.nixlore.dev>
In-Reply-To: <601605@nixpkgs.nixlore.dev>
References: <601605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601605/commits/5bc4c22703e7cd47b4a010cd886bd056ee17dbe4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dolt/package.nix b/pkgs/by-name/do/dolt/package.nix
index a920c1910ef5..da81da95affe 100644
--- a/pkgs/by-name/do/dolt/package.nix
+++ b/pkgs/by-name/do/dolt/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "dolt";
-  version = "2.7.8";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "dolthub";
     repo = "dolt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K/qutUTbCidXS3JyZnBvMq63uQ/vTHcyBYag050BBI8=";
+    hash = "sha256-H4zkLDHBYE//cbzH1m2fpbuNA8CLYv6lSxmSXgQaRcs=";
   };
 
   modRoot = "./go";
   subPackages = [ "cmd/dolt" ];
-  vendorHash = "sha256-GAdbOZ8MWr6sCrT1qQtE4/dR2tM1+Snes8Tag32hrMI=";
+  vendorHash = "sha256-41XizsGWF9ljENjlweh/X2IcD0QylNxAyRKk68ctT+Q=";
   proxyVendor = true;
   doCheck = false;
 
