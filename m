From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: 1.0.0-alpha.31 -> 1.0.0-alpha.35
Date: Sun, 17 Jan 2021 00:45:44 +0000
Message-ID: <109592.patch.5b809848b4d4@nixpkgs.nixlore.dev>
In-Reply-To: <109592@nixpkgs.nixlore.dev>
References: <109592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109592/commits/5b809848b4d4af866519f8d6e2ef256c03d3854f
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/pijul/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index a00332a93ce7..2e33e4986d63 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -13,14 +13,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pijul";
-  version = "1.0.0-alpha.31";
+  version = "1.0.0-alpha.35";
 
   src = fetchCrate {
     inherit version pname;
-    sha256 = "sha256-dSwQlALN0E87o86sasuNFPTZN6SRCuxP6pI7wi4uRf4";
+    sha256 = "02x4v63shlbnyppwm10qv8smbfz6a8kpwr3rcvzwpa0blqx2sq4n";
   };
 
-  cargoSha256 = "sha256-Xwk5bX9o41M/1BmkOpAscGQHikhzV+9qAwVz0qI7FRA";
+  cargoSha256 = "1hmj9470x1ynj5phxsyi0gakzmxbmgb5y51xarrks34f9z7a655v";
 
   cargoBuildFlags = lib.optional gitImportSupport "--features=git";
 
