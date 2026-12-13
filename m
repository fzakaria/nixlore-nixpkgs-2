From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejson: 1.6.1 -> 1.7.0
Date: Sun, 13 Dec 2026 16:31:20 +0000
Message-ID: <601920.patch.68f43981aa36@nixpkgs.nixlore.dev>
In-Reply-To: <601920@nixpkgs.nixlore.dev>
References: <601920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601920/commits/68f43981aa36501f88bbc7fe1e9d46003ed1f627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejson/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ej/ejson/package.nix b/pkgs/by-name/ej/ejson/package.nix
index d8796d6ccd35..47a086207455 100644
--- a/pkgs/by-name/ej/ejson/package.nix
+++ b/pkgs/by-name/ej/ejson/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ejson";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "ejson";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kODtwNi9g7g/gX3jEII9BiftDlg7Gv4Q2JS1pvwjnDg=";
+    sha256 = "sha256-fLpzCVuTLwZ9QHIZpeMtmtmSScn8weD4YJr14epzCzQ=";
   };
 
-  vendorHash = "sha256-/CN29g4MWLr7C4hFoJEt2CzSoU5lja90brZTkmUITaE=";
+  vendorHash = "sha256-JYuEr8bTZ06XnF/9I9XHmYB46F9OIYTjmeGIJ82OAzw=";
 
   ldflags = [
     "-s"
