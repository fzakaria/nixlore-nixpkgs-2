From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folo: 1.18.0 -> 1.19.0
Date: Sun, 13 Dec 2026 15:44:54 +0000
Message-ID: <601901.patch.4556fa449945@nixpkgs.nixlore.dev>
In-Reply-To: <601901@nixpkgs.nixlore.dev>
References: <601901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601901/commits/4556fa44994503c9e93481b4050311a3ede65e4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
index 30ef2a0be076..cfc4afa444ec 100644
--- a/pkgs/by-name/fo/folo/package.nix
+++ b/pkgs/by-name/fo/folo/package.nix
@@ -15,13 +15,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "folo";
 
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "RSSNext";
     repo = "Folo";
     tag = "desktop/v${finalAttrs.version}";
-    hash = "sha256-7fscXgNqp/R6dyKgn1kyhqtjWVTh5Z0wx1w4Ne5g9F4=";
+    hash = "sha256-WH2hefWP51tuFMtB2IU+krfjdPqZidKE0UvIrO9EGTA=";
   };
 
   nativeBuildInputs = [
