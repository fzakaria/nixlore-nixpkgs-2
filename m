From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 2.0.1 -> 2.0.2
Date: Sun, 13 Dec 2026 21:16:39 +0000
Message-ID: <602042.patch.f2ef086cb21d@nixpkgs.nixlore.dev>
In-Reply-To: <602042@nixpkgs.nixlore.dev>
References: <602042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602042/commits/f2ef086cb21d5a983ff29874b6891e4c89586f77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index 0083baa5ce3a..f20c5d4258a5 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -12,15 +12,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zDfcmT5e3voJ99TEf0CLJnVIyNqjX02kHmPO753Ehbc=";
+    hash = "sha256-Tf9Nop0BGAMBc3UVYEtMa8oAZ/UhL5JCm5G0h1mumCE=";
   };
-  cargoHash = "sha256-ZPSb0h+cA/7DG6DvzujqxuaBETN1ATmWtUzyzUVG2tU=";
+  cargoHash = "sha256-5f0F2RHhnzIYfJVdFh8i7qVA/42Cqn2jHOS3nRESxT8=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
