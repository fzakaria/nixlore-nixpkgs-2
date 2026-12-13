From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wac-cli: 0.12.0 -> 0.12.1
Date: Sun, 13 Dec 2026 00:13:41 +0000
Message-ID: <601607.patch.cec84d8e528c@nixpkgs.nixlore.dev>
In-Reply-To: <601607@nixpkgs.nixlore.dev>
References: <601607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601607/commits/cec84d8e528c02e36466d00ba03122bd3f1d6ebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wac-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wac-cli/package.nix b/pkgs/by-name/wa/wac-cli/package.nix
index 81b9e6fb2120..316958450434 100644
--- a/pkgs/by-name/wa/wac-cli/package.nix
+++ b/pkgs/by-name/wa/wac-cli/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wac-cli";
-  version = "0.12.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wac";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XfUi+ANWhgxKVFpx+7iPxivB9/H8xuCdFde4wppJlUg=";
+    hash = "sha256-cwNvT0/IpzzMbiTDjjWJqOP5PO8WYcdGVxXkWoEjv+E=";
   };
 
-  cargoHash = "sha256-qaf3Kc7bBnqE+ecap5yUuLdQ8gXaRaIPE+uA8Hq9wDQ=";
+  cargoHash = "sha256-bYn9tZC99aOw0CoPrGQHlV3LhYtLq/zlw2c9EcQ11Wc=";
 
   passthru.updateScript = nix-update-script { };
 
