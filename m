From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wego: 2.1 -> 2.2
Date: Sun, 11 Jun 2023 00:03:02 +0000
Message-ID: <237128.patch.c8a9300f4541@nixpkgs.nixlore.dev>
In-Reply-To: <237128@nixpkgs.nixlore.dev>
References: <237128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237128/commits/c8a9300f45419d296653e8c323e0d379ad30e4c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wego/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/wego/default.nix b/pkgs/applications/misc/wego/default.nix
index d446e057174d..4620386b9c27 100644
--- a/pkgs/applications/misc/wego/default.nix
+++ b/pkgs/applications/misc/wego/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "wego";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "schachmat";
     repo = pname;
     rev = version;
-    sha256 = "sha256-lMcrFwYtlnivNjSbzyiAEAVX6ME87yB/Em8Cxb1LUS4=";
+    sha256 = "sha256-bkbH3RewlYYNamAhAZGWQmzNdGB06K3m/D8ScsQP9ic=";
   };
 
-  vendorSha256 = "sha256-kv8c0TZdxCIfmkgCLDiNyoGqQZEKUlrNLEbjlG9rSPs=";
+  vendorHash = "sha256-aXrXw/7ZtSZXIKDMZuWPV2zAf0e0lU0QCBhua7tHGEY=";
 
   meta = with lib; {
     homepage = "https://github.com/schachmat/wego";
