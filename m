From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocover-cobertura: 1.5.0 -> 1.6.0
Date: Mon, 14 Dec 2026 01:41:14 +0000
Message-ID: <602151.patch.849bda71141a@nixpkgs.nixlore.dev>
In-Reply-To: <602151@nixpkgs.nixlore.dev>
References: <602151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602151/commits/849bda71141ad1d50309f7d32b8219c59d19e795
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocover-cobertura/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gocover-cobertura/package.nix b/pkgs/by-name/go/gocover-cobertura/package.nix
index 5da3c78a68cb..7f721d531acf 100644
--- a/pkgs/by-name/go/gocover-cobertura/package.nix
+++ b/pkgs/by-name/go/gocover-cobertura/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gocover-cobertura";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "boumenot";
     repo = "gocover-cobertura";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-7NrdoAUwbN6S19elYkYEiDbxIFVOaAnT7CbYZej/cfs=";
+    sha256 = "sha256-3k0kRTRqAqDnQ0YM48dHv3fFGH0pFLY+NtK5HGPIjtM=";
   };
 
   deleteVendor = true;
